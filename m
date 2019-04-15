From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: fix stdenv-darwin; remove Bison dependency
Date: Mon, 15 Apr 2019 02:36:40 +0000
Message-ID: <59553.rc275192514@nixpkgs.nixlore.dev>
In-Reply-To: <59553.patch.9bc0d0efb7c1@nixpkgs.nixlore.dev>
References: <59553@nixpkgs.nixlore.dev> <59553.patch.9bc0d0efb7c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59553#discussion_r275192514
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
> @@ -15,6 +15,7 @@ stdenv.mkDerivation rec {
>        url = "https://git.savannah.gnu.org/gitweb/?p=gettext.git;a=patch;h=dce3a16e5e9368245735e29bf498dcd5e3e474a4";
>        sha256 = "1lpjwwcjr1sb879faj0xyzw02kma0ivab6xwn3qciy13qy6fq5xn";
>      })
> +    ./CVE-2018-18751-bison.patch

Could you hide this under `lib.optional stdenv.isDarwin` so that this is no rebuild on linux?
