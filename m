From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add `isStorePath` tests
Date: Tue, 30 May 2017 14:21:47 +0000
Message-ID: <26223.rc119113040@nixpkgs.nixlore.dev>
In-Reply-To: <26223.patch.3e3d3ac29550@nixpkgs.nixlore.dev>
References: <26223@nixpkgs.nixlore.dev> <26223.patch.3e3d3ac29550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26223#discussion_r119113040
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -88,6 +87,35 @@ runTests {
> [...]
> +    expr =
> +      let goodPath =
> +            "/nix/store/d945ibfx9x185xf04b890y4f9g3cbb63-python-2.7.11";
> +      in {
> +        storePath = isStorePath goodPath;
> +        storePathAppendix = isStorePath
> +          "${goodPath}/bin/python";
> +        nonAbsolute = isStorePath (concatStrings (tail (stringToCharacters goodPath)));

maybe add `otherPath = isStorePath "/something/else"`?
