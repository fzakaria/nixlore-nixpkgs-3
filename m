From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos: doc: implement related packages in the manual (again)
Date: Fri, 19 Jan 2018 14:02:46 +0000
Message-ID: <33898.rc162628817@nixpkgs.nixlore.dev>
In-Reply-To: <33898.patch.ee3220440da5@nixpkgs.nixlore.dev>
References: <33898@nixpkgs.nixlore.dev> <33898.patch.ee3220440da5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33898#discussion_r162628817
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix
> @@ -71,8 +71,8 @@ let
>      inherit (lists) singleton foldr fold foldl foldl' imap0 imap1
>        concatMap flatten remove findSingle findFirst any all count
>        optional optionals toList range partition zipListsWith zipLists
> -      reverseList listDfs toposort sort take drop sublist last init
> -      crossLists unique intersectLists subtractLists
> +      reverseList listDfs toposort sort compareLists take drop sublist
> +      last init crossLists unique intersectLists subtractLists

One of the intentions behind making the inherits explicit here is so we don't need to make all the lib functions available in the top level, but instead say `lib.lists.compareLists`. If this seems like a reasonable thing to do, would you like to not `inherit` them here? It could be we're just not ready for that yet, seeing as I don't think many functions aren't exposed at the top level here.
