From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New package for `yubikey-manager-qt`
Date: Tue, 12 Feb 2019 11:10:16 +0000
Message-ID: <55587.c462718505@nixpkgs.nixlore.dev>
In-Reply-To: <55587@nixpkgs.nixlore.dev>
References: <55587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55587#issuecomment-462718505
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks a lot for stepping through the feedback. Although the program starts for me, it doesn't detect a YubiKey for me (`yubikey-personalization-gui` is installed in my `nixos-config` and detects it). Am I missing any additional `udev` rules? In that case we should document this i.e. in `doc/package-notes.xml`.

I also had a hard time to figure this out...

You need to have the pcscd service (from pcsclite) configured for the program to work. (`services.systemd.pcsclite.enabled = true;` if I remember correctly -- I am not at home right now)

And you need the udev rules from `libu2f-host` enabled for Firefox to recognize the stick for authentication. (`services.udev.packages = [ libu2f-hosts ];`)

update: 

This is the configuration I have in place:
```
  services.pcscd.enable = true;
  services.pcscd.plugins = [ pkgs.acsccid pkgs.ccid ];

  services.udev.packages = [ pkgs.libu2f-host ];
```
I think `pkgs.acsccid` is not really needed for a Yubikey.
