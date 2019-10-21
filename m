From: "AmandaCameron" <AmandaCameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: Fix vscode-with-extensions with #70486
Date: Mon, 21 Oct 2019 14:23:55 +0000
Message-ID: <71264.rc337047114@nixpkgs.nixlore.dev>
In-Reply-To: <71264.rc336823986@nixpkgs.nixlore.dev>
References: <71264@nixpkgs.nixlore.dev> <71264.rc336823986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71264#discussion_r337047114
X-GitHub-Login: AmandaCameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/with-extensions.nix b/pkgs/applications/editors/vscode/with-extensions.nix
> @@ -61,15 +65,23 @@ runCommand "${wrappedPkgName}-with-extensions-${wrappedPkgVersion}" {
> [...]
>    meta = vscode.meta;
> -} ''
> +} (if system == "x86_64-darwin" then ''
> +  mkdir -p $out/bin/
> +  mkdir -p "$out/Applications/${longName}.app/Contents/MacOS"
> +
> +  for path in PkgInfo Frameworks Resources _CodeSignature Info.plist; do
> +    cp -r "${vscode}/Applications/${longName}.app/Contents/$path" "$out/Applications/${longName}.app/Contents/"

I'm having some trouble testing this with `nix-review wip` -- not sure if I'm not understanding the tool properly, or what. I'm not sure if macOS will handle those directories being a symlink though.

`nix-review wip` run (with the suggested change applied):
```
❯ nix-shell -p nix-review --run 'nix-review wip'
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0
$ git worktree add /Users/amanda/.cache/nix-review/rev-75537715afe7df4e599da483399e63aabb358b66-dirty-3/nixpkgs 22b0be560914b738e5342148caebd5c575b5a0b9
Preparing worktree (detached HEAD 22b0be56091)
Updating files: 100% (20075/20075), done.
HEAD is now at 22b0be56091 Merge pull request #70509 from doronbehar/package-snzip
$ nix-env -f /Users/amanda/.cache/nix-review/rev-75537715afe7df4e599da483399e63aabb358b66-dirty-3/nixpkgs -qaP --xml --out-path --show-trace
error: while querying the derivation named 'libcutl-1.10.0':
while evaluating the attribute 'majmin' of the derivation 'libcutl-1.10.0' at /Users/amanda/.cache/nix-review/rev-75537715afe7df4e599da483399e63aabb358b66-dirty-3/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:191:11:
invalid regular expression '([[:digit:]].[[:digit:]]*+).*', at /Users/amanda/.cache/nix-review/rev-75537715afe7df4e599da483399e63aabb358b66-dirty-3/nixpkgs/pkgs/development/libraries/libcutl/default.nix:21:28
Applying `nixpkgs` diff...
error: patch failed: pkgs/applications/editors/vscode/with-extensions.nix:70
error: pkgs/applications/editors/vscode/with-extensions.nix: patch does not apply
Failed to apply diff in /Users/amanda/.cache/nix-review/rev-75537715afe7df4e599da483399e63aabb358b66-dirty-3/nixpkgs
$ git worktree prune
```
