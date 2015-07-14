From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Huge performance regression in NixOS evaluation
Date: Tue, 14 Jul 2015 06:49:27 +0000
Message-ID: <8152.c121146715@nixpkgs.nixlore.dev>
In-Reply-To: <8152@nixpkgs.nixlore.dev>
References: <8152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8152#issuecomment-121146715
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't find any significant usage of `replaceChars` except for nixos/modules/system/boot/systemd{,-lib}.nix where we use `pathSafeName` and `shellEscape` in `makeUnit` and `makeJobScript`. However, that seems the same approach as in 14.12.
