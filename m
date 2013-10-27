From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: command_not_found_handle() gives inaccurate hint on how to install "gpg"
Date: Sun, 27 Oct 2013 09:26:32 +0000
Message-ID: <1126.c27165694@nixpkgs.nixlore.dev>
In-Reply-To: <1126@nixpkgs.nixlore.dev>
References: <1126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1126#issuecomment-27165694
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you mean? These packages _do_ contain a gpg executable:

```
$ nix-env -p /tmp/test -iA gnupg1compat
installing `gnupg1compat-0'
building path(s) `/nix/store/h4fddz59ri6v66s1g419nbpmwmmxl3m9-user-environment'
created 4 symlinks in user environment

$ ll /tmp/test/bin/
total 44K
lrwxrwxrwx 3 root root  4 Jan  1  1970 gpg -> gpg2
lrwxrwxrwx 2 root root 65 Jan  1  1970 gpg2 -> /nix/store/5xbs71i51xlabfw157q8vzm2v0jbysl5-gnupg-2.0.22/bin/gpg2
lrwxrwxrwx 2 root root 70 Jan  1  1970 gpg-agent -> /nix/store/5xbs71i51xlabfw157q8vzm2v0jbysl5-gnupg-2.0.22/bin/gpg-agent
lrwxrwxrwx 2 root root 68 Jan  1  1970 gpgconf -> /nix/store/5xbs71i51xlabfw157q8vzm2v0jbysl5-gnupg-2.0.22/bin/gpgconf
lrwxrwxrwx 2 root root 78 Jan  1  1970 gpg-connect-agent -> /nix/store/5xbs71i51xlabfw157q8vzm2v0jbysl5-gnupg-2.0.22/bin/gpg-connect-agent
lrwxrwxrwx 2 root root 71 Jan  1  1970 gpgkey2ssh -> /nix/store/5xbs71i51xlabfw157q8vzm2v0jbysl5-gnupg-2.0.22/bin/gpgkey2ssh
lrwxrwxrwx 2 root root 73 Jan  1  1970 gpgparsemail -> /nix/store/5xbs71i51xlabfw157q8vzm2v0jbysl5-gnupg-2.0.22/bin/gpgparsemail
lrwxrwxrwx 2 root root 66 Jan  1  1970 gpgsm -> /nix/store/5xbs71i51xlabfw157q8vzm2v0jbysl5-gnupg-2.0.22/bin/gpgsm
lrwxrwxrwx 2 root root 77 Jan  1  1970 gpgsm-gencert.sh -> /nix/store/5xbs71i51xlabfw157q8vzm2v0jbysl5-gnupg-2.0.22/bin/gpgsm-gencert.sh
lrwxrwxrwx 3 root root  5 Jan  1  1970 gpgv -> gpgv2
lrwxrwxrwx 2 root root 66 Jan  1  1970 gpgv2 -> /nix/store/5xbs71i51xlabfw157q8vzm2v0jbysl5-gnupg-2.0.22/bin/gpgv2
lrwxrwxrwx 2 root root 68 Jan  1  1970 kbxutil -> /nix/store/5xbs71i51xlabfw157q8vzm2v0jbysl5-gnupg-2.0.22/bin/kbxutil
lrwxrwxrwx 2 root root 71 Jan  1  1970 watchgnupg -> /nix/store/5xbs71i51xlabfw157q8vzm2v0jbysl5-gnupg-2.0.22/bin/watchgnupg
```
