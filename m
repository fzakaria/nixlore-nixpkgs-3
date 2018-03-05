From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soulseekqt: init at 2016-1-17 (last official stable)
Date: Mon, 05 Mar 2018 17:49:12 +0000
Message-ID: <36343.rc172271509@nixpkgs.nixlore.dev>
In-Reply-To: <36343.patch.96a3f1b54670@nixpkgs.nixlore.dev>
References: <36343@nixpkgs.nixlore.dev> <36343.patch.96a3f1b54670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36343#discussion_r172271509
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/soulseekqt/default.nix b/pkgs/applications/networking/p2p/soulseekqt/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +with stdenv.lib;
> +
> +stdenv.mkDerivation rec {
> +  name = "soulseekqt-${version}";
> +  version = "2016-1-17";
> +
> +  mainbin = "SoulseekQt-" + (version) +"-"+ (if stdenv.is64bit then "64bit" else "32bit");

Could you move this attribute out of the derivation attributes (by using `let ... in mkDerivation ...`) since it is not used by the builder.
