From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Odd `cabal configure` behavior in nix-shell breaks `cabal test`
Date: Sun, 31 Jan 2016 23:07:04 +0000
Message-ID: <12737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12737
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As can be seen in the output of `ag`, the version registered in `dist/setup/setup.version` differs from the actual version of cabal.  Very interesting..

```
[nix-shell:~/src/language-c-quote]$ rm dist -rf

[nix-shell:~/src/language-c-quote]$ cabal --version
cabal-install version 1.22.3.0
using version 1.22.2.0 of the Cabal library 

[nix-shell:~/src/language-c-quote]$ cabal configure                                            
Warning: The package list for 'hackage.haskell.org' does not exist. Run 'cabal
update' to download it.
Resolving dependencies...
[1 of 1] Compiling Main             ( dist/setup/setup.hs, dist/setup/Main.o )
Linking ./dist/setup/setup ...
Configuring language-c-quote-0.11.4...

[nix-shell:~/src/language-c-quote]$ ag '1.22.5.0' dist                                         
dist/setup/setup.version
1:Version {versionBranch = [1,22,5,0], versionTags = []}

[nix-shell:~/src/language-c-quote]$ cabal test
cabal: You need to re-run the 'configure' command. The version of Cabal being used has changed (was Cabal-1.22.5.0, now Cabal-1.22.2.0).
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12737
