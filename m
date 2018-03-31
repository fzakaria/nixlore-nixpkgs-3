From: "rdnetto" <rdnetto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh does not source set-environment when run as a non-login shell
Date: Sat, 31 Mar 2018 01:20:50 +0000
Message-ID: <20548.c377655713@nixpkgs.nixlore.dev>
In-Reply-To: <20548@nixpkgs.nixlore.dev>
References: <20548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20548#issuecomment-377655713
X-GitHub-Login: rdnetto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into the same problem. IMO, there are at least three different problems here:
* the [User Management](https://nixos.org/nixos/manual/#sec-user-management) section of the manual does not document how to set the shell, or that setting `programs.$SHELL.enable` is a requirement for non-Bash shells to work correctly
* the logic for creating a user should assert that `programs.$SHELL.enable` is set, and error out if it is not
* grepping the Manual for ZSH doesn't indicate anything about the existance of `programs.zsh.*`. It turns out this is documented in the [appendix](https://nixos.org/nixos/manual/options.html), but there are no top-level links in the manual that would tell someone it exists - I only found it by googling for the option.

EDIT: Actually, it turns out that the need to enable the shell is documented [here](https://nixos.org/nixos/manual/options.html#opt-users.users._name__.shell). So the real issue is the discoverability of the appendix and its contents.
