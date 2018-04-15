From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup-generator: add postFixup
Date: Sun, 15 Apr 2018 20:43:33 +0000
Message-ID: <38961.rc181596296@nixpkgs.nixlore.dev>
In-Reply-To: <38961.patch.caed1877ebf7@nixpkgs.nixlore.dev>
References: <38961@nixpkgs.nixlore.dev> <38961.patch.caed1877ebf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38961#discussion_r181596296
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/cryptsetup-generator.nix b/pkgs/os-specific/linux/systemd/cryptsetup-generator.nix
> @@ -13,6 +13,18 @@ stdenv.lib.overrideDerivation systemd (p: {
>      ninja systemd-cryptsetup systemd-cryptsetup-generator
>    '';
>  
> +  # The rpath to the shared systemd library is not added by meson. The

This comment needs to be updated. Meson sets the rpath now, but it is not done in this derivation because ninja `install` target (which would take care of that) is not used.
