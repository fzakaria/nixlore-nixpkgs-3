From: "4e6" <4e6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Compute Engine image fails to fetch SSH keys
Date: Fri, 29 Dec 2017 19:46:03 +0000
Message-ID: <24273.c354492040@nixpkgs.nixlore.dev>
In-Reply-To: <24273@nixpkgs.nixlore.dev>
References: <24273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24273#issuecomment-354492040
X-GitHub-Login: 4e6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had troubles trying to boot the google-cloud-image using NixOps.
For now, this is the [minimal working configuration](https://github.com/4e6/nixops-minimal/blob/19bccd819781613a3091a9ac894b0e99f1630a52/gce-minimal.nix) and its [journalctl boot log](https://gist.github.com/4e6/9016b5243062bac803cc5ddaf9166c89).
```
$ nixops --version
NixOps 1.5.2                   
$ nix-channel --list
nixpkgs https://nixos.org/channels/nixos-17.09
```
## fetch-ssh-keys.service

After a thorough investigation, I found that `fetch-ssh-keys.service` duplicates the `fetch-ssh-keys-start.service` and can be [disabled](https://github.com/4e6/nixops-minimal/blob/19bccd819781613a3091a9ac894b0e99f1630a52/gce-minimal.nix#L25-L31).

@8573 looking at your boot log, you are having issues with the `fetch-ssh-keys-start.service` and not the `fetch-ssh-keys.service`. The names are very confusing. For me `fetch-ssh-keys-start.service` works well and is able to fetch the keys from instance's metadata correctly.

## google-instance-setup.service

First, `fetch-ssh-keys-start.service` downloads `/etc/ssh/ssh_host_ed25519_key`, host key of the instance.
```
Dec 29 18:12:07 localhost fetch-ssh-keys-start[891]: Downloaded /etc/ssh/ssh_host_ed25519_key
Dec 29 18:12:07 localhost systemd[1]: Starting SSH Daemon...
Dec 29 18:12:09 localhost sshd-pre-start[914]: Generating public/private rsa key pair.
Dec 29 18:12:09 localhost sshd-pre-start[914]: Your identification has been saved in /etc/ssh/ssh_host_rsa_key.
Dec 29 18:12:09 localhost sshd-pre-start[914]: Your public key has been saved in /etc/ssh/ssh_host_rsa_key.pub.
```
Next, `google_instance_setup` overwrites it by generating a new host key.
```
Dec 29 18:14:41 machine google_instance_setup[3333]: instance-setup: INFO Generating SSH key /etc/ssh/ssh_host_ed25519_key.
Dec 29 18:14:41 machine instance-setup[3333]: INFO Generating SSH key /etc/ssh/ssh_host_ed25519_key.
```
This result in an error when trying to ssh to the host:
```
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
@    WARNING: REMOTE HOST IDENTIFICATION HAS CHANGED!     @
@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
IT IS POSSIBLE THAT SOMEONE IS DOING SOMETHING NASTY!
Someone could be eavesdropping on you right now (man-in-the-middle attack)!
It is also possible that a host key has just been changed.
The fingerprint for the ED25519 key sent by the remote host is
SHA256:mpfuuc1GASOCQaUO9XLmqrDzZjwFAq8aT4U++Hoe3I8.
Please contact your system administrator.
Add correct host key in /home/dbushev/.ssh/known_hosts to get rid of this message.
Offending ED25519 key in /home/dbushev/.ssh/known_hosts:8
ED25519 host key for 35.225.30.45 has changed and you have requested strict checking.
Host key verification failed.
```
I thought `google-instance-setup` generates new key because is not able to fetch the metadata:
```
Dec 29 18:14:36 machine google_instance_setup[3333]: instance-setup: ERROR GET request error retrieving metadata. <urlopen error [Errno 101] Network is unreachable>.
Dec 29 18:14:36 machine instance-setup[3333]: ERROR GET request error retrieving metadata. <urlopen error [Errno 101] Network is unreachable>.
```
But even sequencing it after the `dhcpcd.service`, the error is gone, but it still overwrites the keys.

I was able to [fix it](https://github.com/4e6/nixops-minimal/blob/19bccd819781613a3091a9ac894b0e99f1630a52/gce-minimal.nix#L35-L61) only by backing up the keys and restoring after the `google-instance-setup` is done.

## Summary

I'll update https://github.com/NixOS/nixpkgs/pull/33004 and remove the part that closes this issue. I also understand that these problems go beyond the scope of this issue. I'll see what's there in the issue tracker, and maybe create a separate one for the `google-instance-setup`
