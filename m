From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tig: fix tig-completion's dependency on __git_complete
Date: Mon, 14 Sep 2020 21:11:07 +0000
Message-ID: <85218.c692316646@nixpkgs.nixlore.dev>
In-Reply-To: <85218@nixpkgs.nixlore.dev>
References: <85218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85218#issuecomment-692316646
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR didn't fix Zsh completion, which still complains with:

```
$ tig -- WARNING: this script is deprecated, please see git-completion.zsh
/nix/store/g92x5762p69g82fwx722gfqf15n4x0rr-tig-2.5.1/share/bash-completion/completions/tig:99: command not found: __git_complete
```

When using Zsh, `git-completion.bash` needs to be sourced by `tig-completion.zsh` with `GIT_SOURCING_ZSH_COMPLETION=y`.

A better patch would be not to source Git completion from `tig-completion.bash` when the shell is Zsh

``` diff
+ # fixes tig-completion __git-complete dependency
+ sed -i '1s;^;[[ -z $ZSH_VERSION ]] && source ${git}/share/bash-completion/completions/git\n;' contrib/tig-completion.bash
+
```

And substitute `git-completion.bash` also in `tig-completion.zsh` (which this PR missed), so it can be source properly from `tig-completion.zsh` instead of using the patched `source` command at the top of `tig-completion.bash`.

``` diff
     substituteInPlace contrib/tig-completion.zsh \
-      --replace 'e=$(dirname ''${funcsourcetrace[1]%:*})/tig-completion.bash' "e=$out/etc/bash_completion.d/tig-completion.bash"
+      --replace 'e=$(dirname ''${funcsourcetrace[1]%:*})/tig-completion.bash' "e=$out/share/bash-completion/completions/tig" \
+      --replace 'e=$(dirname ''${funcsourcetrace[1]%:*})/git-completion.bash' 'e=${git}/share/bash-completion/completions/git'
```

Not sure if the syntax is right (I just edited the files manually), but the point is clear I think. Both `tig-completion.bash` and `git-completion.bash` should be replaced in `tig-completion.zsh`.

I have no idea how to setup Nix to create and test the patch, that's why I am commenting here.
