From: "bcardiff" <bcardiff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crystal: init at 0.29.0
Date: Fri, 23 Aug 2019 22:17:33 +0000
Message-ID: <63725.rc317318818@nixpkgs.nixlore.dev>
In-Reply-To: <63725.patch.f21aa0995b21@nixpkgs.nixlore.dev>
References: <63725@nixpkgs.nixlore.dev> <63725.patch.f21aa0995b21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63725#discussion_r317318818
X-GitHub-Login: bcardiff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -1,11 +1,11 @@
> [...]
>  , boehmgc, libatomic_ops, pcre, libevent, libiconv, llvm, clang, which, zlib }:
>  
>  # We need multiple binaries as a given binary isn't always able to build
> -# (even slightly) older or newer version.
> +# (even slightly) older or newer versions.
>  # - 0.26.1 can build 0.25.x and 0.26.x but not 0.27.x
> -# - 0.27.2 can build 0.27.x but not 0.25.x and 0.26.x
> +# - 0.27.2 can build 0.27.x but not 0.25.x, 0.26.x and 0.29.x

I'm intrigued by how crystal is starting to become maintained in nixpkgs.

Is there are stable change to be done once a new version is released?

Usually the last `0.m.p` version should be used to build any `0.(m+1).q` version. That is how Crystal releases works. That is the rule that should be followed since the compiler is bootstrapped. Although in the past there were some hiccups with this rule.

In brew, when `0.m.p` is released we built that tag using the GitHub binary release of the latest `0.m-1.q` version.
But from what I "understand" from the formula after a first version of the compiler got into nix the new ones are built after it. Having a new lineage. Am I right?
