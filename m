From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sat, 14 Jan 2017 01:46:37 +0000
Message-ID: <21268.rc96104612@nixpkgs.nixlore.dev>
In-Reply-To: <21268.rc96101650@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.rc96101650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r96104612
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -9,8 +9,40 @@
> [...]
> -  system
> +{ # Misc parameters kept the same for all stages
> +  #
> +
> +  # Utility functions, could just import but passing in for efficiency
> +  lib
> +
> +, # Use to reevaluate Nixpkgs; a dirty hack that should be removed

:+1:
