From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fmtlib: add pkgconfig
Date: Wed, 24 Oct 2018 13:29:43 +0000
Message-ID: <48960.rc227788056@nixpkgs.nixlore.dev>
In-Reply-To: <48960.patch.65e103c48213@nixpkgs.nixlore.dev>
References: <48960@nixpkgs.nixlore.dev> <48960.patch.65e103c48213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48960#discussion_r227788056
X-GitHub-Login: Synthetica9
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

`pkgs.fetchpatch` is also not in scope, so you need to add it to your arguments (I'd reccomend removing the `pkgs`, and adding `fetchpatch` as an argument.)
