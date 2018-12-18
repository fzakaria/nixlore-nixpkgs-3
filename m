From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bash: Fix prompt regression in Emacs term mode
Date: Tue, 18 Dec 2018 03:18:58 +0000
Message-ID: <52458.rc242395715@nixpkgs.nixlore.dev>
In-Reply-To: <52458.patch.b4b67177b53c@nixpkgs.nixlore.dev>
References: <52458@nixpkgs.nixlore.dev> <52458.patch.b4b67177b53c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52458#discussion_r242395715
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
> @@ -98,7 +98,12 @@ in
>            if [ "$TERM" != "dumb" -o -n "$INSIDE_EMACS" ]; then
>              PROMPT_COLOR="1;31m"
>              let $UID && PROMPT_COLOR="1;32m"
> -            PS1="\n\[\033[$PROMPT_COLOR\][\[\e]0;\u@\h: \w\a\]\u@\h:\w]\$\[\033[0m\] "
> +            if [ -n "$INSIDE_EMACS" ]; then

Is emacs not already skipped in the condition above?
