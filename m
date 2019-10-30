From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: Fix building with musl on GCC 8
Date: Wed, 30 Oct 2019 12:41:04 +0000
Message-ID: <71480.rc340589397@nixpkgs.nixlore.dev>
In-Reply-To: <71480.rc337128336@nixpkgs.nixlore.dev>
References: <71480@nixpkgs.nixlore.dev> <71480.rc337128336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71480#discussion_r340589397
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
> @@ -40,7 +40,21 @@ callPackage ./common.nix { inherit stdenv; } {
> [...]
> +        # TODO: This (returning a string or `null`, instead of a list) is to
> +        #       not trigger a mass rebuild due to the introduction of the
> +        #       musl-specific flags below.
> +        #       At next change to non-musl glibc builds, remove this `then`
> +        #       and the above condition, instead keeping only the `else` below.
> +        then (if withGd then "-Wno-error=stringop-truncation" else null)
> +        else
> +          builtins.concatLists [

I think what you propose is what I'm already doing :)

Have a close look: The expression is

```
concatLists [ ["-Wno-error=stringop-truncation"] ["-Wno-error=attribute-alias"] ]
==
[ "-Wno-error=stringop-truncation" "-Wno-error=attribute-alias"" ]
```

I've also checked it with `nix show-derivation`.
