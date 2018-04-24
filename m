From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] .version: don't read from `.version` and deduplicate `.version-suffix` references
Date: Tue, 24 Apr 2018 19:02:17 +0000
Message-ID: <39416.rc183845745@nixpkgs.nixlore.dev>
In-Reply-To: <39416.patch.9274ea390348@nixpkgs.nixlore.dev>
References: <39416@nixpkgs.nixlore.dev> <39416.patch.9274ea390348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39416#discussion_r183845745
X-GitHub-Login: fpletz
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

I think we should adopt a similar naming as the `system.nixos` [NixOS module is using](https://github.com/Ma27/nixpkgs/blob/fb9dbf8de2ad01b9c57ed991a11bafa1d38d42e2/nixos/modules/misc/version.nix#L17).

Suggestion:

  * `version` -> `release`
  * `suffix` -> `versionSuffix`
  * `nixpkgsVersion` -> `version`

Maybe prefix some or all with `nixpkgs` or `nixos` or split out an extra lib namespace for this kind of information?

Any more ideas?
