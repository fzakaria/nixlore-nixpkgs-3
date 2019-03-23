From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corretto8: init at 8.202.08.2
Date: Sat, 23 Mar 2019 05:55:05 +0000
Message-ID: <55156.rc268383528@nixpkgs.nixlore.dev>
In-Reply-To: <55156.rc268383322@nixpkgs.nixlore.dev>
References: <55156@nixpkgs.nixlore.dev> <55156.rc268383322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55156#discussion_r268383528
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/corretto.nix b/pkgs/development/compilers/openjdk/corretto.nix
> @@ -0,0 +1,88 @@
> [...]
> +      (fetchpatch {
> +        url = "http://icedtea.classpath.org/hg/icedtea8/raw-file/cea1a48810dd/patches/pr3597.patch";
> +        sha256 = "1dy79l5jq8npdx35i9aq9xai5lz9k35db65phkvham69ch4564g7";
> +      })
> +
> +      # Some minor patches to OpenJDK to get everything building; taken from:
> +      #   https://github.com/corretto/corretto-8/issues/23
> +      ./corretto.patch

By itself this is benign, I guess, but it still adds to the overall amount of unnecessary stuff in the repo. Your call.
