From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] bazel, tensorflow: enable Darwin source build
Date: Sat, 24 Mar 2018 18:38:57 +0000
Message-ID: <37608.rc176916694@nixpkgs.nixlore.dev>
In-Reply-To: <37608.rc176305700@nixpkgs.nixlore.dev>
References: <37608@nixpkgs.nixlore.dev> <37608.rc176305700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37608#discussion_r176916694
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -71,7 +92,7 @@ stdenv.mkDerivation rec {
>  
>    # Build the CPP and Java examples to verify that Bazel works.
>  
> -  doCheck = true;
> +  doCheck = false;

I'll change this to `(!stdenv.isDarwin)` if I can't get tests working
