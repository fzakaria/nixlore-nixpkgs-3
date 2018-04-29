From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup-generator: add postFixup
Date: Sun, 29 Apr 2018 20:15:04 +0000
Message-ID: <38961.rc184893651@nixpkgs.nixlore.dev>
In-Reply-To: <38961.rc181596296@nixpkgs.nixlore.dev>
References: <38961@nixpkgs.nixlore.dev> <38961.rc181596296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38961#discussion_r184893651
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/cryptsetup-generator.nix b/pkgs/os-specific/linux/systemd/cryptsetup-generator.nix
> @@ -13,6 +13,18 @@ stdenv.lib.overrideDerivation systemd (p: {
>      ninja systemd-cryptsetup systemd-cryptsetup-generator
>    '';
>  
> +  # The rpath to the shared systemd library is not added by meson. The

@jtojnar Comment updated
