From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] bazel, tensorflow: enable Darwin source build
Date: Thu, 22 Mar 2018 04:27:03 +0000
Message-ID: <37608.rc176305700@nixpkgs.nixlore.dev>
In-Reply-To: <37608.patch.7403394edb4f@nixpkgs.nixlore.dev>
References: <37608@nixpkgs.nixlore.dev> <37608.patch.7403394edb4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37608#discussion_r176305700
X-GitHub-Login: matthewbauer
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

This should be a conditional, I think.
