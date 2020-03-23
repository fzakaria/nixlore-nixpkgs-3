From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cleanSourceWith: don't use baseNameOf
Date: Mon, 23 Mar 2020 09:44:32 +0000
Message-ID: <83201.rc396322426@nixpkgs.nixlore.dev>
In-Reply-To: <83201.patch.07f363fae3b1@nixpkgs.nixlore.dev>
References: <83201@nixpkgs.nixlore.dev> <83201.patch.07f363fae3b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83201#discussion_r396322426
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -63,17 +63,14 @@ rec {
> [...]
>    #
>    cleanSourceWith = { filter ? _path: _type: true, src, name ? null }:
>      let
>        isFiltered = src ? _isLibCleanSourceWith;
>        origSrc = if isFiltered then src.origSrc else src;
>        filter' = if isFiltered then name: type: filter name type && src.filter name type else filter;
> -      name' = if name != null then name else if isFiltered then src.name else baseNameOf src;
> +      name' = if name != null then name else if isFiltered then src.name else "unnamed";

This should probably be `"source"` (unconditionally!) to be in line with other tree fetchers. (See https://github.com/NixOS/nix/commit/65b5f177b5fbb1b0778ede047a13a3cee9c59cfe.)
