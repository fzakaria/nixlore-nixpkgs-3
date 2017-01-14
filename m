From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sat, 14 Jan 2017 01:38:21 +0000
Message-ID: <21268.rc96104209@nixpkgs.nixlore.dev>
In-Reply-To: <21268.rc96101650@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.rc96101650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r96104209
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -9,8 +9,40 @@
> [...]
> -  system
> +{ # Misc parameters kept the same for all stages
> +  #
> +
> +  # Utility functions, could just import but passing in for efficiency
> +  lib
> +
> +, # Use to reevaluate Nixpkgs; a dirty hack that should be removed

This *isn't* used for normal bootstrapping. calling this doesn't just eval one stage, but does a whole fresh rebootstrap of the entire thing. currently used for i686-forced packages, and getting build tools for some arm ram flasher thingy.

The former is kind a x86-specific hack. With this we could do a real cross-compile but then we wouldn't share hashes with native x86_32. The latter is interesting, and implies maybe there should be some "lightweight" way to get cross tools without creating a bootstrapping stage? I dunno I say future work on both counts.
