From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: abort -> throw where it makes sense
Date: Mon, 27 Aug 2018 09:01:55 +0000
Message-ID: <45637.rc212910796@nixpkgs.nixlore.dev>
In-Reply-To: <45637.r149633150@nixpkgs.nixlore.dev>
References: <45637@nixpkgs.nixlore.dev> <45637.r149633150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45637#discussion_r212910796
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -60,14 +60,14 @@ rec {
> [...]
>      else if length defs != 1 then
>        throw "The unique option `${showOption loc}' is defined multiple times, in ${showFiles (getFiles defs)}."
>      else (head defs).value;
>  
>    /* "Merge" option definitions by checking that they all have the same value. */
>    mergeEqualOption = loc: defs:
> -    if defs == [] then abort "This case should never happen."
> +    if defs == [] then throw "This case should never happen."

`abort`
