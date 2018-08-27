From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: abort -> throw where it makes sense
Date: Mon, 27 Aug 2018 09:00:56 +0000
Message-ID: <45637.rc212910559@nixpkgs.nixlore.dev>
In-Reply-To: <45637.r149633150@nixpkgs.nixlore.dev>
References: <45637@nixpkgs.nixlore.dev> <45637.r149633150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45637#discussion_r212910559
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -184,7 +184,7 @@ rec {
>        if isList x   then list ind x else
>        if isAttrs x  then attrs ind x else
>        if isFloat x  then float ind x else
> -      abort "generators.toPlist: should never happen (v = ${v})";
> +      throw "generators.toPlist: should never happen (v = ${v})";

as above
