From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fmtlib: add pkgconfig
Date: Wed, 24 Oct 2018 15:09:01 +0000
Message-ID: <48960.rc227832734@nixpkgs.nixlore.dev>
In-Reply-To: <48960.patch.65e103c48213@nixpkgs.nixlore.dev>
References: <48960@nixpkgs.nixlore.dev> <48960.patch.65e103c48213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48960#discussion_r227832734
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
> @@ -9,6 +9,12 @@ stdenv.mkDerivation rec {
>      rev = "${version}";
>      sha256 = "1cd8yq8va457iir1hlf17ksx11fx2hlb8i4jml8gj1875pizm0pk";
>    };
> +  patches = [
> +    pkgs.fetchpatch {
> +      url = "https://github.com/fmtlib/fmt/pull/916/commits/57ae5189351665715c98b3b6ca8595b30d83033f.patch";

Now that the patch is merged you can also pull from master.
