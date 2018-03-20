From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Factor in tiny bit of `meta.platform` checking
Date: Tue, 20 Mar 2018 00:13:53 +0000
Message-ID: <37395.rc175624031@nixpkgs.nixlore.dev>
In-Reply-To: <37395.patch.e547bd0dc419@nixpkgs.nixlore.dev>
References: <37395@nixpkgs.nixlore.dev> <37395.patch.e547bd0dc419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37395#discussion_r175624031
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -67,4 +67,23 @@ rec {
> [...]
> +       1. (legacy) a system string.
> +
> +       2. (modern) a pattern for the platform `parsed` field.
> +
> +     We can inject these into a patten for the whole of a structured platform,
> +     and then match that.
> +  */
> +  platformMatch = platform: elem: let

CC @vcunat I did this and not `matchPlatform` because the platform comes before the pattern, but maybe it's best to keep normal English word order here.
