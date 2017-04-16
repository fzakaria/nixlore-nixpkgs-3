From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-open: init at 1.3.0
Date: Sun, 16 Apr 2017 14:48:20 +0000
Message-ID: <24938.c294355557@nixpkgs.nixlore.dev>
In-Reply-To: <24938@nixpkgs.nixlore.dev>
References: <24938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24938#issuecomment-294355557
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm  Thanks for your feedback, I updated the PR to remove the `...`. About your question, git-open doesn't really capture the git binary. In short, when you execute `git foo`, git looks for `git-foo` in your `PATH` and calls it. A better explanation from the official git documentation:
> Git subcommands are standalone executables that live in the Git exec path, normally /usr/lib/git-core. The git executable itself is a thin wrapper that knows where the subcommands live, and runs them by passing command-line arguments to them. (If "git foo" is not found in the Git exec path, the wrapper will look in the rest of your $PATH for it. Thus, it’s possible to write local Git extensions that don’t live in system space.)

For even more information:
- [How to integrate new subcommands](https://www.kernel.org/pub/software/scm/git/docs/howto/new-command.html)
- [git builtin API](https://www.kernel.org/pub/software/scm/git/docs/technical/api-builtin.html)

PD: I also updated `git-and-tools/default.nix` to keep `git-open` in alphabetical order
