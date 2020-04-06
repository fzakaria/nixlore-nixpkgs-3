From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Wine series3
Date: Mon, 06 Apr 2020 23:36:55 +0000
Message-ID: <71216.rc404451179@nixpkgs.nixlore.dev>
In-Reply-To: <71216.patch.6d0436c79b49@nixpkgs.nixlore.dev>
References: <71216@nixpkgs.nixlore.dev> <71216.patch.6d0436c79b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71216#discussion_r404451179
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/base.nix b/pkgs/misc/emulators/wine/base.nix
> @@ -94,6 +94,15 @@ stdenv.mkDerivation ((lib.optionalAttrs (buildScript != null) {
> [...]
>    doCheck = false;
>  
> +  # the relevant check in configure.ac will fail under nix as we are not
> +  # using the system supplied compiler tools. We will subsequently *not*
> +  # pass `-mmacosx-version-min` in the LDFLAGS, and end up with a linked
> +  # binary against 10.14 which *does* contain a __DATA,__dyld section and
> +  # then horribly fail to run on Mojave.
> +  postConfigure = lib.optional (stdenv.hostPlatform.isDarwin) ''

This should work as well:
```suggestion
  makeFlags = lib.optional (stdenv.hostPlatform.isDarwin) "LDFLAGS=-mmacosx-version-min=10.7";
```
Otherwise replace `optional` with `optionalString` and please use substituteInPlace instead of sed as it prints warning if the original string is not found.
