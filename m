From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fmtlib: add pkgconfig
Date: Wed, 24 Oct 2018 10:06:50 +0000
Message-ID: <48960.rc227725158@nixpkgs.nixlore.dev>
In-Reply-To: <48960.patch.65e103c48213@nixpkgs.nixlore.dev>
References: <48960@nixpkgs.nixlore.dev> <48960.patch.65e103c48213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48960#discussion_r227725158
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
> @@ -9,6 +9,10 @@ stdenv.mkDerivation rec {
>      rev = "${version}";
>      sha256 = "1cd8yq8va457iir1hlf17ksx11fx2hlb8i4jml8gj1875pizm0pk";
>    };
> +  patches = [
> +    # https://github.com/fmtlib/fmt/pull/916

Might use something like the following then:


```nix
patches = [
  (fetchPatch {
    name = "0001-add-fmt";
    url = "https://github.com/fmtlib/fmt/pull/916.patch";
    sha256 = "xxxxxxxxxxxxxxxxxxxxxxxxx";
  })
];
