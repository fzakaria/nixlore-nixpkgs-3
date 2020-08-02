From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acl2: build standard library as well
Date: Sun, 02 Aug 2020 05:57:04 +0000
Message-ID: <85903.rc464035954@nixpkgs.nixlore.dev>
In-Reply-To: <85903.rc464035021@nixpkgs.nixlore.dev>
References: <85903@nixpkgs.nixlore.dev> <85903.rc464035021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85903#discussion_r464035954
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9612,6 +9612,7 @@ in
>    ### DEVELOPMENT / INTERPRETERS
>  
>    acl2 = callPackage ../development/interpreters/acl2 { };
> +  acl2-minimal = callPackage ../development/interpreters/acl2 { certifyBooks = false; };

The current situation is that `acl2` has no books but is cached at `cache.nixos.org`. After this PR, `acl2-minimal` will be what `acl2` used to be, and `acl2` will now have all the books compiled and certified etc., but will not be cached at `cache.nixos.org` and will be unavailable to people who don't want to turn on `allowUnfree`.

So I was concerned that if I didn't include `acl2-minimal` here, this PR could be considered a step backwards from the status quo, because while you could indeed do `acl2.override ({ certifyBooks = false; })` to get the old package, it would no longer be cached at `cache.nixos.org` since it would have no attribute in `all-packages.nix`. So for people who wanted ACL2 without the books, this would be strictly worse than before.

But no, personally I would not use this `acl2-minimal` package.
