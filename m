From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] watson: added bash/zsh completions
Date: Tue, 28 Apr 2020 06:56:58 +0000
Message-ID: <86056.rc416373834@nixpkgs.nixlore.dev>
In-Reply-To: <86056.rc416033810@nixpkgs.nixlore.dev>
References: <86056@nixpkgs.nixlore.dev> <86056.rc416033810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86056#discussion_r416373834
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/watson/default.nix b/pkgs/applications/office/watson/default.nix
> @@ -14,7 +14,15 @@ buildPythonApplication rec {
> [...]
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/share/bash-completion/completions
> +    mv watson.completion $out/share/bash-completion/completions/watson
> +
> +    mkdir -p $out/share/zsh/site-functions/
> +    mv watson.zsh-completion $out/share/zsh/site-functions/_watson

thanks, the PR is using `installShellFiles` now
