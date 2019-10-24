From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Repaired pythonModules.qscintilla-qt5
Date: Thu, 24 Oct 2019 19:17:08 +0000
Message-ID: <71641.c546063230@nixpkgs.nixlore.dev>
In-Reply-To: <71641@nixpkgs.nixlore.dev>
References: <71641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71641#issuecomment-546063230
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [ ]  Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`

I've run `LC_ALL=C.utf-8 nix run nixpkgs.nix-review -c nix-review pr 71641` and got this output:

```
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0 pull/71641/head:refs/nix-review/1
$ git worktree add /home/das-g/.cache/nix-review/pr-71641-2/nixpkgs c6af1f6e03c1e82e7c7d30cc955d3387b685150d
Preparing worktree (detached HEAD c6af1f6e03c)
HEAD is now at c6af1f6e03c verilator: 4.018 -> 4.020
$ git merge --no-commit ad2bc2ead0e1c34769d56a9484851e82ec9ece41
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --max-jobs 8 --option build-use-sandbox true -f /home/das-g/.cache/nix-review/pr-71641-2/build.nix
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
https://github.com/NixOS/nixpkgs/pull/71641
5 package were build:
python27Packages.qscintilla-qt5 python37Packages.qscintilla-qt5 python38Packages.qscintilla-qt5 qgis qgis-unwrapped

$ nix-shell /home/das-g/.cache/nix-review/pr-71641-2/shell.nix
```
- [x] In the resulting nix-shell, I was able to start QGIS by executing `qgis`. :+1:
