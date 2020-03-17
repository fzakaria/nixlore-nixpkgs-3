From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Minor module improvements
Date: Tue, 17 Mar 2020 18:29:00 +0000
Message-ID: <82751.rc393886241@nixpkgs.nixlore.dev>
In-Reply-To: <82751.patch.e931de58a2f7@nixpkgs.nixlore.dev>
References: <82751@nixpkgs.nixlore.dev> <82751.patch.e931de58a2f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82751#discussion_r393886241
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -407,13 +413,16 @@ rec {
>        };
>      defsFinal = defsFinal'.values;
>  
> +    invalidDefinitionExceptionOrNull =

@roberth I don't think this needs to be exposed though, it can be a `let in` within the `mergedValue` instead
