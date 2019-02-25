From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: generate autocompletions from man pages
Date: Mon, 25 Feb 2019 15:35:11 +0000
Message-ID: <52464.rc259880189@nixpkgs.nixlore.dev>
In-Reply-To: <52464.rc259821209@nixpkgs.nixlore.dev>
References: <52464@nixpkgs.nixlore.dev> <52464.rc259821209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52464#discussion_r259880189
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -169,18 +178,77 @@ in
> [...]
> +        set fish_complete_path $prev "/etc/fish/generated_completions" $post
> +      end
> +    '';
> +
> +    environment.etc."fish/generated_completions".source =
> +      let
> +        # paths later in the list will overwrite those already linked
> +        destructiveSymlinkJoin =

Excellent point - I didn't know about buildEnv. I've switched to use that instead.
