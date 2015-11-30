From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: strongswan: replace kmod with config.system.sbin.modprobe
Date: Mon, 30 Nov 2015 15:35:20 +0000
Message-ID: <8343.c160662933@nixpkgs.nixlore.dev>
In-Reply-To: <8343@nixpkgs.nixlore.dev>
References: <8343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8343#issuecomment-160662933
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the errors disappeared because `pkgs.kmod` doesn't look in the right modules directory and
[config.system.sbin.modprobe](https://github.com/NixOS/nixpkgs/blob/3c559278b4b0afd12c6ec4cd9bfb598c9a223d21/nixos/modules/system/boot/modprobe.nix#L11) does.
