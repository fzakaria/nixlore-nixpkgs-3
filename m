From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: abort -> throw where it makes sense
Date: Mon, 27 Aug 2018 09:00:00 +0000
Message-ID: <45637.rc212910277@nixpkgs.nixlore.dev>
In-Reply-To: <45637.r149633150@nixpkgs.nixlore.dev>
References: <45637@nixpkgs.nixlore.dev> <45637.r149633150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45637#discussion_r212910277
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -72,7 +72,7 @@ rec {
>    */
>    getAttrFromPath = attrPath: set:
>      let errorMsg = "cannot find attribute `" + concatStringsSep "." attrPath + "'";
> -    in attrByPath attrPath (abort errorMsg) set;
> +    in attrByPath attrPath (throw errorMsg) set;

+1
