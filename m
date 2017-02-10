From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pcsclite: refactor
Date: Fri, 10 Feb 2017 00:32:27 +0000
Message-ID: <21991.c278822051@nixpkgs.nixlore.dev>
In-Reply-To: <21991@nixpkgs.nixlore.dev>
References: <21991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21991#issuecomment-278822051
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonslp can you share the commands you used to restart those services in a way that fixes it?  It won't work for me:

```
% sudo systemctl stop pcscd.service && sudo systemctl restart pcscd.socket && kill $(pidof gpg-agent) && eval "$(gpg-agent --daemon --enable-ssh-support --sh)"
Warning: Stopping pcscd.service, but it can still be activated by:
  pcscd.socket
% lsusb
Bus 001 Device 003: ID 1050:0115 Yubico.com Yubikey NEO(-N) U2F+CCID
Bus 001 Device 002: ID 80ee:0021 VirtualBox USB Tablet
Bus 001 Device 001: ID 1d6b:0001 Linux Foundation 1.1 root hub
% gpg2 --card-status
gpg: selecting openpgp failed: No such device
gpg: OpenPGP card not available: No such device
```

Trace here: https://gist.github.com/eqyiel/9a1b2f078c7e1059c4e5139bb8c62f7f

You mentioned in your other post that you have additional udev entries to support U2F, would you mind sharing those?
