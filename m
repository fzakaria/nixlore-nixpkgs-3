From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildBazelPackage: poison all the fixed output derivations
Date: Mon, 02 Mar 2020 16:31:39 +0000
Message-ID: <80953.rc386503839@nixpkgs.nixlore.dev>
In-Reply-To: <80953.patch.fa6c5c3dc76a@nixpkgs.nixlore.dev>
References: <80953@nixpkgs.nixlore.dev> <80953.patch.fa6c5c3dc76a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80953#discussion_r386503839
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -3,6 +3,9 @@
> [...]
>  , lib
>  }:
> +let
> +  bazelPkg = bazel;
> +in
>  
>  let
>    bazelPkg = bazel;

I think this is duplicated now
