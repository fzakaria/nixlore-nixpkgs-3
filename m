From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add types.strMatching
Date: Wed, 06 Dec 2017 10:45:28 +0000
Message-ID: <32256.rc155201867@nixpkgs.nixlore.dev>
In-Reply-To: <32256.patch.70cf39be0759@nixpkgs.nixlore.dev>
References: <32256@nixpkgs.nixlore.dev> <32256.patch.70cf39be0759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32256#discussion_r155201867
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -219,6 +219,14 @@ rec {
> [...]
>  
> +  /* Turn a string into a Nix expression representing that string
> +
> +     Example:
> +       escapeNixString "hello\${}\n"
> +       => "\"hello\\\${}\\n\""
> +  */
> +  escapeNixString = s: escape ["$"] (builtins.toJSON s);

What's the use case for this function? It seems to me that if you need to escape a Nix string, you're doing it wrong. Also using a combination of `toJSON` and `escape` seems weird.
