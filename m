From: "diamondburned" <diamondburned@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Verify that X server logs are written to the journal
Date: Mon, 15 Jun 2020 07:14:40 +0000
Message-ID: <19236.c643948472@nixpkgs.nixlore.dev>
In-Reply-To: <19236@nixpkgs.nixlore.dev>
References: <19236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19236#issuecomment-643948472
X-GitHub-Login: diamondburned
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gdm` does not:

```
 ❤ ▶ journalctl -b -u display-manager.service 
-- Logs begin at Fri 2020-01-31 18:00:37 PST, end at Mon 2020-06-15 00:13:52 PDT. --
Jun 15 00:06:58 hanaharu systemd[1]: Starting X11 Server...
Jun 15 00:06:59 hanaharu systemd[1]: Started X11 Server.
Jun 15 00:07:31 hanaharu gdm-password][2161]: gkr-pam: unable to locate daemon control file
Jun 15 00:07:31 hanaharu gdm-password][2161]: gkr-pam: stashed password to try later in open session
Jun 15 00:07:31 hanaharu gdm-password][2161]: pam_unix(gdm-password:session): session opened for user diamond by (uid=0)
Jun 15 00:07:31 hanaharu gdm-password][2161]: gkr-pam: gnome-keyring-daemon started properly and unlocked keyring
Jun 15 00:07:37 hanaharu gdm[1419]: Child process -1496 was already dead.
```

Edit: This command does:

```sh
journalctl -t /nix/store/3i6hxv2kknxpv99g3mq7p325jabixfyp-gdm-3.34.1/libexec/gdm-x-session
```
