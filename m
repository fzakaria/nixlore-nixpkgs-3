From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh completion/fpath not set in mosh/tmux
Date: Tue, 18 Feb 2020 14:52:18 +0000
Message-ID: <80437.c587498160@nixpkgs.nixlore.dev>
In-Reply-To: <80437@nixpkgs.nixlore.dev>
References: <80437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80437#issuecomment-587498160
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What was the reasoning for not changing the environment of interactive non-login shells?

Um, this was six years ago, but I will attempt to answer the question. :sweat_smile: Consider this scenario:

1. You log in and the shell environment is initialized.
1. You make some local changes to the environment, and export them.
1. You open a sub-shell and the shell environment is re-initialized.
1. The changes made in the parent shell environment are not present in the sub-shell, as one would expect.

Basically, the zsh initialization process would clobber any environment that you tried to propagate from a parent shell into a child sub-shell.
