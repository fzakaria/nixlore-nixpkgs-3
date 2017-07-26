From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/string: added parseDomain and parseEmail
Date: Wed, 26 Jul 2017 09:38:55 +0000
Message-ID: <27648.rc129525907@nixpkgs.nixlore.dev>
In-Reply-To: <27648.patch.eb9664fcd16f@nixpkgs.nixlore.dev>
References: <27648@nixpkgs.nixlore.dev> <27648.patch.eb9664fcd16f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27648#discussion_r129525907
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -497,4 +497,108 @@ rec {
> [...]
> +       => null
> +  */
> +  parseEmail = email: (
> +    with rec {
> +      b = builtins;
> +      regex   = "^([^.@][^@]*[^.@]|[^.@])@([^.@][^@]*[^.@]|[^.@])$";
> +      matched = b.match regex email;
> +      mayFail = b.tryEval (

Please don't use `tryEval`, it's a horrible function with poorly specified semantics that are not a good match for a purely functional language. It seems to me that an `if-then-else` would work just as well as a series of assertions.
