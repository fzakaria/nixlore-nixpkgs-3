From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add isInStore and isPath, slighly change isStorePath
Date: Thu, 16 Nov 2017 13:03:23 +0000
Message-ID: <31715.rc151406965@nixpkgs.nixlore.dev>
In-Reply-To: <31715.patch.05f5ab7ca1a0@nixpkgs.nixlore.dev>
References: <31715@nixpkgs.nixlore.dev> <31715.patch.05f5ab7ca1a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31715#discussion_r151406965
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -429,7 +429,7 @@ rec {
>    */
>    fixedWidthNumber = width: n: fixedWidthString width "0" (toString n);
>  
> -  /* Check whether a value is a store path.
> +  /* Check whether a string or a path is a store path.

It’s still a value, since we’re returning a bool for every possible value. I’d change the docs to:

```
/* Check whether a value is a store path.
   Every literal path (e.g. `./foobar`) is a store path,
   every string that points to a file directly under `buildins.storeDir` as well.
*/
```
