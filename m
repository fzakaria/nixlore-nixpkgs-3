From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-powerlevel10k: init at unstable-2019-12-19
Date: Tue, 24 Dec 2019 19:32:14 +0000
Message-ID: <76386.rc361217028@nixpkgs.nixlore.dev>
In-Reply-To: <76386.patch.6eb0aee387e8@nixpkgs.nixlore.dev>
References: <76386@nixpkgs.nixlore.dev> <76386.patch.6eb0aee387e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76386#discussion_r361217028
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-powerlevel10k/default.nix b/pkgs/shells/zsh/zsh-powerlevel10k/default.nix
> @@ -0,0 +1,39 @@
> +{ stdenv, fetchFromGitHub, substituteAll, pkgs }:
> +
> +# To make use of this derivation, use
> +# `programs.zsh.promptInit = "source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme";`

`nixos/modules/programs/zsh/oh-my-zsh.nix` sets `programs.zsh.interactiveShellInit` instead of `programs.zsh.promptInit` - I wonder what's the difference?

Also, what about adding a small NixOS module?
