From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bash: set title in PS1
Date: Tue, 18 Dec 2018 03:33:20 +0000
Message-ID: <51678.rc242397460@nixpkgs.nixlore.dev>
In-Reply-To: <51678.patch.d53077b20c4f@nixpkgs.nixlore.dev>
References: <51678@nixpkgs.nixlore.dev> <51678.patch.d53077b20c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51678#discussion_r242397460
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
> @@ -98,7 +98,7 @@ in
>            if [ "$TERM" != "dumb" -o -n "$INSIDE_EMACS" ]; then
>              PROMPT_COLOR="1;31m"
>              let $UID && PROMPT_COLOR="1;32m"
> -            PS1="\n\[\033[$PROMPT_COLOR\][\u@\h:\w]\\$\[\033[0m\] "

Before there were two `\\` before the dollar sign. Was this indented?
