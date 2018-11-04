From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell generic bash completions break cross-compilation
Date: Sun, 04 Nov 2018 19:32:27 +0000
Message-ID: <49748.c435698440@nixpkgs.nixlore.dev>
In-Reply-To: <49748@nixpkgs.nixlore.dev>
References: <49748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49748#issuecomment-435698440
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's actually a very very predictable script that does not depend on the options. For this reason, duplicating it in Nix is actually feasible.

It depends only on the executable name/path and the command name.
[Source.](https://github.com/pcapriotti/optparse-applicative/blob/c38c20fb91713e1e8e1114b6fad1ce30d483da1c/Options/Applicative/BashCompletion.hs#L162)

Example:

```
$ nix-shell -p dhall --run 'stack --bash-completion-script dhall'
_stack()
{
    local CMDLINE
    local IFS=$'\n'
    CMDLINE=(--bash-completion-index $COMP_CWORD)

    for arg in ${COMP_WORDS[@]}; do
        CMDLINE=(${CMDLINE[@]} --bash-completion-word $arg)
    done

    COMPREPLY=( $(dhall "${CMDLINE[@]}") )
}

complete -o filenames -F _stack stack
```
