From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update to latest rust snapshot
Date: Fri, 21 Nov 2014 00:53:46 +0000
Message-ID: <5056.c63908127@nixpkgs.nixlore.dev>
In-Reply-To: <5056@nixpkgs.nixlore.dev>
References: <5056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5056#issuecomment-63908127
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Michael,

I have a proposed update in this commit: https://github.com/wizeman/nixpkgs/commit/855241400cf09d7f20c875e693ce7e2f04f272e6
I will push the update as soon as I confirm that rust compiles and all tests pass.

To answer your question, you can obtain the sha256 for `fetchgit` by running the following command:
```
$ nix-prefetch-git --fetch-submodules --url git://github.com/rust-lang/rust [ --rev <commit-hash> ]
```
You can convert the sha256 that `nix-prefetch-git` outputs to base32 by doing:
```
$ nix-hash --type sha256 --to-base32 <hash>
```
