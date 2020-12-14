From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sources: Add explicitSource
Date: Mon, 14 Dec 2020 10:02:58 +0000
Message-ID: <56985.rc542257643@nixpkgs.nixlore.dev>
In-Reply-To: <56985.rc263146447@nixpkgs.nixlore.dev>
References: <56985@nixpkgs.nixlore.dev> <56985.rc263146447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56985#discussion_r542257643
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -101,4 +101,201 @@ rec {
> [...]
> +    if tree == null
> +      then true
> +      else
> +        if path == []
> +          then false
> +          else
> +            let
> +              component = builtins.head path;

It's preferable to avoid `with`, so Nix can perform scope checking and improve lookup performance of performance-sensitive code like this.
