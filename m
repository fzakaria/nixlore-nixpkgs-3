From: "progval" <progval@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mastodon-bot: init at 2020-03-22
Date: Mon, 13 Apr 2020 11:00:16 +0000
Message-ID: <84906.c612854201@nixpkgs.nixlore.dev>
In-Reply-To: <84906@nixpkgs.nixlore.dev>
References: <84906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84906#issuecomment-612854201
X-GitHub-Login: progval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably an arch-specific issue, but it fails to run on my computer (aarch64):
```
[nix-shell:~/nixpkgs]$ nixpkgs-review pr 84906
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/84906/head:refs/nixpkgs-review/1
remote: Enumerating objects: 81, done.
remote: Counting objects: 100% (81/81), done.
remote: Compressing objects: 100% (16/16), done.
remote: Total 108 (delta 66), reused 70 (delta 63), pack-reused 27
Receiving objects: 100% (108/108), 164.32 KiB | 1007.00 KiB/s, done.
Resolving deltas: 100% (70/70), completed with 42 local objects.
From https://github.com/NixOS/nixpkgs
   87d598e310c..64e9b709de1  master     -> refs/nixpkgs-review/0
$ git worktree add /home/val/.cache/nixpkgs-review/pr-84906-6/nixpkgs 64e9b709de127bee205acb1903708185f65db6dc
Preparing worktree (detached HEAD 64e9b709de1)
Updating files: 100% (21440/21440), done.
HEAD is now at 64e9b709de1 Merge pull request #84954 from unode/master
$ git merge --no-commit e984c350ebcd2ed174edbe687703661607115c21
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/val/.cache/nixpkgs-review/pr-84906-6/build.nix
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
https://github.com/NixOS/nixpkgs/pull/84906
1 package built:
mastodon-bot

$ nix-shell /home/val/.cache/nixpkgs-review/pr-84906-6/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-84906-6]$ mastodon-bot
Could not locate the bindings file. Tried:
 → /nix/store/2j0nxvkcx6fs5dsabfkl19c0ixkf6bss-node_mastodon-bot-2020-03-22/lib/node_modules/mastodon-bot/node_modules/deasync/build/deasync.node
 → /nix/store/2j0nxvkcx6fs5dsabfkl19c0ixkf6bss-node_mastodon-bot-2020-03-22/lib/node_modules/mastodon-bot/node_modules/deasync/build/Debug/deasync.node
 → /nix/store/2j0nxvkcx6fs5dsabfkl19c0ixkf6bss-node_mastodon-bot-2020-03-22/lib/node_modules/mastodon-bot/node_modules/deasync/build/Release/deasync.node
 → /nix/store/2j0nxvkcx6fs5dsabfkl19c0ixkf6bss-node_mastodon-bot-2020-03-22/lib/node_modules/mastodon-bot/node_modules/deasync/out/Debug/deasync.node
 → /nix/store/2j0nxvkcx6fs5dsabfkl19c0ixkf6bss-node_mastodon-bot-2020-03-22/lib/node_modules/mastodon-bot/node_modules/deasync/Debug/deasync.node
 → /nix/store/2j0nxvkcx6fs5dsabfkl19c0ixkf6bss-node_mastodon-bot-2020-03-22/lib/node_modules/mastodon-bot/node_modules/deasync/out/Release/deasync.node
 → /nix/store/2j0nxvkcx6fs5dsabfkl19c0ixkf6bss-node_mastodon-bot-2020-03-22/lib/node_modules/mastodon-bot/node_modules/deasync/Release/deasync.node
 → /nix/store/2j0nxvkcx6fs5dsabfkl19c0ixkf6bss-node_mastodon-bot-2020-03-22/lib/node_modules/mastodon-bot/node_modules/deasync/build/default/deasync.node
 → /nix/store/2j0nxvkcx6fs5dsabfkl19c0ixkf6bss-node_mastodon-bot-2020-03-22/lib/node_modules/mastodon-bot/node_modules/deasync/compiled/11.13.0/linux/arm64/deasync.node
	 bindings (/nix/store/2j0nxvkcx6fs5dsabfkl19c0ixkf6bss-node_mastodon-bot-2020-03-22/lib/node_modules/mastodon-bot/node_modules/bindings/bindings.cljs:88:9)
	 Object.<anonymous> (/nix/store/2j0nxvkcx6fs5dsabfkl19c0ixkf6bss-node_mastodon-bot-2020-03-22/lib/node_modules/mastodon-bot/node_modules/deasync/index.cljs:30:31)
	 Module._compile (internal/modules/cjs/loader.cljs:805:30)
	 Object.Module._extensions..js (internal/modules/cjs/loader.cljs:816:10)
	 Module.load (internal/modules/cjs/loader.cljs:672:32)
	 tryModuleLoad (internal/modules/cjs/loader.cljs:612:12)
	 Function.Module._load (internal/modules/cjs/loader.cljs:604:3)
	 Module.require (internal/modules/cjs/loader.cljs:711:19)
	 require (internal/modules/cjs/helpers.cljs:14:16)
	 Object.<anonymous> (/nix/store/2j0nxvkcx6fs5dsabfkl19c0ixkf6bss-node_mastodon-bot-2020-03-22/lib/node_modules/.bin/mastodon-bot:2:41)
```
