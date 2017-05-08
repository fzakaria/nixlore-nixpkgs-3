From: "league" <league@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-git-prompt: Init at 0.5
Date: Mon, 08 May 2017 01:12:10 +0000
Message-ID: <25515.rc115160565@nixpkgs.nixlore.dev>
In-Reply-To: <25515.rc115135113@nixpkgs.nixlore.dev>
References: <25515@nixpkgs.nixlore.dev> <25515.rc115135113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25515#discussion_r115160565
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh-git-prompt/default.nix b/pkgs/shells/zsh-git-prompt/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +       url = "https://github.com/olivierverdier/zsh-git-prompt.git";
> +       rev = "0a6c8b610e799040b612db8888945f502a2ddd9d";
> +       sha256 = "19x1gf1r6l7r6i7vhhsgzcbdlnr648jx8j84nk2zv1b8igh205hw";
> +     };
> +     prePatch = ''
> +        substituteInPlace zshrc.sh                       \
> +          --replace ':-"python"' ':-"haskell"'           \
> +          --replace 'python '    '${python}/bin/python ' \

Thanks, incorporated that change into 7c185d4.
