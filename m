From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchGit` requires `git` as runtime dependency
Date: Sun, 03 May 2020 13:36:48 +0000
Message-ID: <46603.c623111532@nixpkgs.nixlore.dev>
In-Reply-To: <46603@nixpkgs.nixlore.dev>
References: <46603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46603#issuecomment-623111532
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vidyu You could use `fetchgit` from nixpkgs instead of `builtins.fetchGit`. If you need ssh key you could override the derivation returned by `fetchgit` and add your other credentials: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgit/default.nix
