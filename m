From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Patches can be made broken right before application
Date: Wed, 26 Dec 2018 10:14:40 +0000
Message-ID: <52919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52919
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See some log:
```
Replace Cabal file with edited version from http://hackage.haskell.org/package/compact-0.1.0.1/revision/1.cabal.
applying patch /nix/store/ja6kpwj6m64gydsxhi2b0w7np5nfr55j-compact_deps.patch                                      
(Stripping trailing CRs from patch; use --binary to disable.)                                             
patching file compact.cabal                                                                                      
Hunk #1 FAILED at 28 (different line endings).                                                        
1 out of 1 hunk FAILED -- saving rejects to file compact.cabal.rej 
```
`compact.cabal` has CR/LF line ending (DOS), the patch originally had LF (Unix) line ending, was updated to CR/LF to be compatible with `compact.cabal`, but `patch` ruined my dream :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52919
