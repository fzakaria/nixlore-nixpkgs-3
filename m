From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add bazel 1 for backwards compatibility
Date: Wed, 26 Feb 2020 10:32:02 +0000
Message-ID: <81033.rc384405308@nixpkgs.nixlore.dev>
In-Reply-To: <81033.patch.b05125b77a58@nixpkgs.nixlore.dev>
References: <81033@nixpkgs.nixlore.dev> <81033.patch.b05125b77a58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81033#discussion_r384405308
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9743,14 +9743,17 @@ in
>  
>    bam = callPackage ../development/tools/build-managers/bam {};
>  
> -  bazel = callPackage ../development/tools/build-managers/bazel {
> +  bazel_base = recurseIntoAttrs (callPackages ../development/tools/build-managers/bazel {

I think the convention (or at least common practice) is to call this `bazelPackages`.
