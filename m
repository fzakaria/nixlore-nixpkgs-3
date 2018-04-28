From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] .version: don't read from `.version` and deduplicate `.version-suffix` references
Date: Sat, 28 Apr 2018 00:12:13 +0000
Message-ID: <39416.rc184831186@nixpkgs.nixlore.dev>
In-Reply-To: <39416.rc183845745@nixpkgs.nixlore.dev>
References: <39416@nixpkgs.nixlore.dev> <39416.rc183845745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39416#discussion_r184831186
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -58,11 +58,12 @@ rec {
> [...]
> +    if pathExists suffixFile then fileContents suffixFile else "pre-git";
> +
>    # Return the Nixpkgs version number.
> -  nixpkgsVersion =
> -    let suffixFile = ../.version-suffix; in
> -    fileContents ../.version
> -    + (if pathExists suffixFile then fileContents suffixFile else "pre-git");
> +  nixpkgsVersion = version + suffix;

I guess you could keep a compatibility alias for `nixpkgsVersion` at least.
