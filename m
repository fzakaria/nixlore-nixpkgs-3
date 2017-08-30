From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Deduplicate some filterSource invocations
Date: Wed, 30 Aug 2017 06:33:30 +0000
Message-ID: <28722.rc135980964@nixpkgs.nixlore.dev>
In-Reply-To: <28722.patch.e2589b3ca22c@nixpkgs.nixlore.dev>
References: <28722@nixpkgs.nixlore.dev> <28722.patch.e2589b3ca22c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28722#discussion_r135980964
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -17,6 +17,8 @@ rec {
>      (type == "directory" && (baseName == ".git" || baseName == ".svn" || baseName == "CVS" || baseName == ".hg")) ||
>      # Filter out backup files.
>      lib.hasSuffix "~" baseName ||
> +    builtins.match "^.*\.sw[a-z]$" baseName != null ||

This matches files like `foo.swp` where the old one didn't. Probably not a big deal though.

Maybe 
````
builtins.match "^\.sw[a-z]$" baseName != null ||
builtins.match "^\..*\.sw[a-z]$" baseName != null ||
````
could work as a less linenoisy version of the original.
