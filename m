From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bash: Fix prompt regression in Emacs term mode
Date: Tue, 18 Dec 2018 05:30:02 +0000
Message-ID: <52458.rc242410935@nixpkgs.nixlore.dev>
In-Reply-To: <52458.rc242397896@nixpkgs.nixlore.dev>
References: <52458@nixpkgs.nixlore.dev> <52458.rc242397896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52458#discussion_r242410935
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
> @@ -98,7 +98,12 @@ in
> [...]
>              PROMPT_COLOR="1;31m"
>              let $UID && PROMPT_COLOR="1;32m"
> -            PS1="\n\[\033[$PROMPT_COLOR\][\[\e]0;\u@\h: \w\a\]\u@\h:\w]\$\[\033[0m\] "
> +            if [ -n "$INSIDE_EMACS" ]; then
> +              # Emacs term mode doesn't support xterm title escape sequence (\e]0;)
> +              PS1="\n\[\033[$PROMPT_COLOR\][\u@\h:\w]\\$\[\033[0m\] "
> +            else
> +              PS1="\n\[\033[$PROMPT_COLOR\][\[\e]0;\u@\h: \w\a\]\u@\h:\w]\$\[\033[0m\] "

One would think `\\$` should be an escaped backslash and a dollar sign. That's not how it evaluates, though.
