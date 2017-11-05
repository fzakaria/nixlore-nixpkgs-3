From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hubstaff: init at 1.2.14
Date: Sun, 05 Nov 2017 03:11:56 +0000
Message-ID: <28873.c341945993@nixpkgs.nixlore.dev>
In-Reply-To: <28873@nixpkgs.nixlore.dev>
References: <28873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28873#issuecomment-341945993
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej, although, TBH, I can only see this adding `$out/libexec` to linked paths:
https://github.com/NixOS/nixpkgs/blob/a86c8599a464f5718241f79dc52d1cb8ad19b261/nixos/modules/services/mail/opensmtpd.nix#L101

But I didn’t grep multiline.

Are you sure of that?

Just checked, and on my system with this package installed globally (`environment.systemPackages = [ hubstaff ];`), `libexec/` is not linked in `/run/current-system/sw/libexec`:
```
% ls /run/current-system/sw 
bin  etc  info  lib  sbin  share
% 
```
