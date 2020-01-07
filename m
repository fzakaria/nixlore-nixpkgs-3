From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell/with-packages-wrapper.nix: install "doc" outputs
Date: Tue, 07 Jan 2020 00:46:59 +0000
Message-ID: <76842.c571380878@nixpkgs.nixlore.dev>
In-Reply-To: <76842@nixpkgs.nixlore.dev>
References: <76842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76842#issuecomment-571380878
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer 

> Yeah this was based off of git merge-base origin/release-19.03 origin/release-19.09 so that it can be merged into master, release-19.09 and release-19.03.

Oh, I see.  That's really smart! I'm happy with this as-is, then.  No need to rebase.

> It looks like it is a result in moving from symlinkJoin to buildEnv.

I've tested your fix in 93aabab and this appears to be working for me.

```console
$ nix-build -E 'with import ./. {}; haskellPackages.ghcWithPackages (p: with p; [aeson conduit lens servant-server])'
...
/nix/store/c36g05zmrflibzy5w6wji2zc0nmry3sf-ghc-8.6.3-with-packages
$ ls /nix/store/c36g05zmrflibzy5w6wji2zc0nmry3sf-ghc-8.6.3-with-packages/share/doc/
adjunctions-4.4
aeson-1.4.2.0
ansi-terminal-0.8.2
...
```
