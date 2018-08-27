From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: abort -> throw where it makes sense
Date: Mon, 27 Aug 2018 09:01:42 +0000
Message-ID: <45637.rc212910742@nixpkgs.nixlore.dev>
In-Reply-To: <45637.r149633150@nixpkgs.nixlore.dev>
References: <45637@nixpkgs.nixlore.dev> <45637.r149633150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45637#discussion_r212910742
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -671,7 +671,7 @@ rec {
>      let
>        fromOpt = getAttrFromPath from options;
>        toOf = attrByPath to
> -        (abort "Renaming error: option `${showOption to}' does not exist.");
> +        (throw "Renaming error: option `${showOption to}' does not exist.");

Also a programmer error, `abort`.
