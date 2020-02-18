From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [19.09] firefox 73
Date: Tue, 18 Feb 2020 11:55:18 +0000
Message-ID: <80327.c587425160@nixpkgs.nixlore.dev>
In-Reply-To: <80327@nixpkgs.nixlore.dev>
References: <80327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80327#issuecomment-587425160
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-review pr 80327 --build-args "--option builders ''"
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs release-19.09:refs/nixpkgs-review/0 pull/80327/head:refs/nixpkgs-review/1
$ git worktree add /home/hexa/.cache/nixpkgs-review/pr-80327-3/nixpkgs 847bf0b8f1702bcdf4f8197e0d18ea75b8d70409
Preparing worktree (detached HEAD 847bf0b8f17)
HEAD is now at 847bf0b8f17 postgresql_11: 11.5 -> 11.7
$ git merge --no-commit 1e8947c11dcda4e0ce560b3090609f7dbcf658ab
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/hexa/.cache/nixpkgs-review/pr-80327-3/build.nix --option builders 
[23 built]
https://github.com/NixOS/nixpkgs/pull/80327
1 package marked as broken and skipped:
conkeror-unwrapped

13 package built:
adoptopenjdk-icedtea-web cargo_1_41 dropbox dropbox-cli firefox-bin-unwrapped firefox-esr-68-unwrapped xulrunner mate.caja-dropbox mozplugger nss_3_49_2 rust-cbindgen_0_1_13 rustc_1_41 slimerjs
```

lgtm
