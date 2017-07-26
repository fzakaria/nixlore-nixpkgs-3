From: "taktoa" <taktoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/string: added parseDomain and parseEmail
Date: Wed, 26 Jul 2017 16:40:58 +0000
Message-ID: <27648.rc129628060@nixpkgs.nixlore.dev>
In-Reply-To: <27648.rc129525907@nixpkgs.nixlore.dev>
References: <27648@nixpkgs.nixlore.dev> <27648.rc129525907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27648#discussion_r129628060
X-GitHub-Login: taktoa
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

I'll remove it. Couldn't resist the Maybe monad style that it allows :smile:
