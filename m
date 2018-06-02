From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libevent: Pull in patches to support LibreSSL 2.7.
Date: Sat, 02 Jun 2018 09:13:56 +0000
Message-ID: <41386.rc192554685@nixpkgs.nixlore.dev>
In-Reply-To: <41386.patch.1808947f7e2d@nixpkgs.nixlore.dev>
References: <41386@nixpkgs.nixlore.dev> <41386.patch.1808947f7e2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41386#discussion_r192554685
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libevent/default.nix b/pkgs/development/libraries/libevent/default.nix
> @@ -13,6 +13,17 @@ stdenv.mkDerivation rec {
>      sha256 = "1hhxnxlr0fsdv7bdmzsnhdz16fxf3jg2r6vyljcl3kj6pflcap4n";
>    };
>  
> +  patches = [
> +    (fetchurl {
> +      url = "https://github.com/libevent/libevent/commit/22dd14945c25600de3cf8b91000c66703b551e4f.patch";

These patches are generated dynamically by GitHub, so `fetchpatch` needs to be used.
