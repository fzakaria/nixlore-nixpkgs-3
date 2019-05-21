From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmap: fix build with new Darwin stdenv
Date: Tue, 21 May 2019 02:22:06 +0000
Message-ID: <61733.rc285829996@nixpkgs.nixlore.dev>
In-Reply-To: <61733.rc285814094@nixpkgs.nixlore.dev>
References: <61733@nixpkgs.nixlore.dev> <61733.rc285814094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61733#discussion_r285829996
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nmap/default.nix b/pkgs/tools/security/nmap/default.nix
> @@ -27,7 +27,14 @@ in stdenv.mkDerivation rec {
>      sha256 = "063fg8adx23l4irrh5kn57hsmi1xvjkar4vm4k6g94ppan4hcyw4";
>    };
>  
> -  patches = ./zenmap.patch;
> +  patches = [ ./zenmap.patch ]
> +    ++ optional stdenv.cc.isClang (
> +      # https://github.com/nmap/nmap/pull/1363

I added a comment here with the details of what the patch fixes. I don't know why it's only necessary in clang, since the code looks invalid in any c++11 environment. I'm trusting the description of upstream PR.
