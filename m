From: "ruediger" <ruediger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs tramp sudo does not work
Date: Mon, 18 Aug 2014 00:38:25 +0000
Message-ID: <3368.c52441149@nixpkgs.nixlore.dev>
In-Reply-To: <3368@nixpkgs.nixlore.dev>
References: <3368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3368#issuecomment-52441149
X-GitHub-Login: ruediger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not use the terminfo database?

``` bash
PROMPT_COLOR="$(tput bold)$(tput setaf 1)"
...
PS1="\n$PROMPT_COLOR[\u@\h:\w]\$$(tput sgr0) "
```

That way it should work correctly as long as TERM and the terminfo database is set correctly.  E.g., for TERM=dumb it should result in no colors.
