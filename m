From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish_update_completions is broken
Date: Sun, 21 Feb 2016 06:38:26 +0000
Message-ID: <12822.c186760037@nixpkgs.nixlore.dev>
In-Reply-To: <12822@nixpkgs.nixlore.dev>
References: <12822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12822#issuecomment-186760037
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fish's `man` is bound to a function which runs `manpath` at one point:

```
quark:~> type man
man is a function with definition
function man --description 'Format and display the on-line manual pages'
        # Work around OS X's "builtin" manpage that everything symlinks to,
        # by prepending our fish datadir to man. This also ensures that man gives fish's
        # man pages priority, without having to put fish's bin directories first in $PATH
        # Temporarily set a MANPATH, unless one is set already
        if not set -q MANPATH
                set -l fish_manpath (dirname $__fish_datadir)/fish/man
                if test -d "$fish_manpath"
                        # Notice local but exported variable
                        set -lx MANPATH "$fish_manpath":(command /nix/store/4f28b69pc7g1j4lwkpwrxgj4ygm7fj6m-man-db-2.7.5/bin/manpath)

                        # Invoke man with this manpath, and we're done
                        command man $argv
                        return
                end
        end

        # If MANPATH is set explicitly, or fish's man pages could not be found,
        # just invoke man normally
        command man $argv
end
```
