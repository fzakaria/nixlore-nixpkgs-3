From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot invoke gccN in nix-shell, where N = 5, 6, 8.
Date: Wed, 10 Jul 2019 17:51:25 +0000
Message-ID: <64557.c510163141@nixpkgs.nixlore.dev>
In-Reply-To: <64557@nixpkgs.nixlore.dev>
References: <64557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64557#issuecomment-510163141
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It actually does work as expected with *nativeBuildInputs* but not buildInputs:
```
$ nix-shell -E 'with import <nixpkgs> {}; runCommandCC "name" { nativeBuildInputs = [ gcc8 ]; } ""' --run 'gcc -version'
```
nativeBuildInputs get precedence over buildInputs, and "gcc" is considered a native build inputs. But, nix-shell -p only does buildInputs. See https://github.com/NixOS/nix/pull/2504
