From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XDG_DATA_DIRS reinitalized to an incomplete value by zshenv
Date: Sun, 21 Jan 2018 11:56:29 +0000
Message-ID: <33219.c359242913@nixpkgs.nixlore.dev>
In-Reply-To: <33219@nixpkgs.nixlore.dev>
References: <33219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33219#issuecomment-359242913
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it would be good with input from somebody with more insight.

But the gist of it from what I can tell is that when an graphical login is started the environment is typically set up through bash, which will source the `set-environment` script and then this environment will be expanded when things start up. Once inside X one can start an xterm, which will start zsh. Since no zsh has run before, there is no `__ETC_ZSHENV_SOURCED` variable in the environment and therefore the content of `/etc/zshenv` will be run, among which is sourcing the `set-environment` script which will effectively reset the environment.

CC semi-random people from the history of the zsh module: @oxij @ttuegel @yacinehmito
