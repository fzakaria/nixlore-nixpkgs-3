From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "linux: inside nix-shell, allow make menuconfig"
Date: Mon, 10 Dec 2018 14:52:13 +0000
Message-ID: <51833.rc240239785@nixpkgs.nixlore.dev>
In-Reply-To: <51833.patch.ffd47d5b16d6@nixpkgs.nixlore.dev>
References: <51833@nixpkgs.nixlore.dev> <51833.patch.ffd47d5b16d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51833#discussion_r240239785
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -266,7 +265,6 @@ stdenv.mkDerivation ((drvAttrs config stdenv.hostPlatform.platform kernelPatches
>        ++ optional (stdenv.lib.versionAtLeast version "4.14") libelf
>        ++ optional (stdenv.lib.versionAtLeast version "4.15") utillinux
>        ++ optionals (stdenv.lib.versionAtLeast version "4.16") [ bison flex ]
> -      ++ optionals stdenv.lib.inNixShell [ pkgconfig ncurses ]

inNixShell is a bit evil ...
