From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callCabal2nix fails
Date: Wed, 02 Oct 2019 12:46:34 +0000
Message-ID: <70250.c537475841@nixpkgs.nixlore.dev>
In-Reply-To: <70250@nixpkgs.nixlore.dev>
References: <70250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70250#issuecomment-537475841
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I clone the repos and run `cabal2nix . --subpath <name>` and then modify the derivation as in the snippet below then everything builds
```
accelerate-llvm = super.haskell.lib.dontCheck (hself.callPackage /home/sundials/accelerate-llvm/accelerate-llvm { });                                                            
# accelerate-llvm = super.haskell.lib.dontCheck (
#   hself.callCabal2nix "accelerate-llvm" (builtins.fetchGit {
#     url = "https://github.com/AccelerateHS/accelerate-llvm";
#     rev = "1680d3fdb34073d2cc25c265968a695525bc1bf2";
#   }) { subpath = "accelerate-llvm"; }
# );
accelerate-llvm-ptx = super.haskell.lib.dontCheck (hself.callPackage /home/sundials/accelerate-llvm/accelerate-llvm-ptx { });                                                    
# accelerate-llvm-ptx = super.haskell.lib.dontCheck (
#   hself.callCabal2nix "accelerate-llvm-ptx" (builtins.fetchGit {
#     url = "https://github.com/AccelerateHS/accelerate-llvm";
#     rev = "1680d3fdb34073d2cc25c265968a695525bc1bf2";
#   }) { subpath = "accelerate-llvm-ptx"; }
# );
accelerate-llvm-native = super.haskell.lib.dontCheck (hself.callPackage /home/sundials/accelerate-llvm/accelerate-llvm-native { });                                              
# accelerate-llvm-native = super.haskell.lib.dontCheck (
#   hself.callCabal2nix "accelerate-llvm-native" (builtins.fetchGit {
#     url = "https://github.com/AccelerateHS/accelerate-llvm";
#     rev = "1680d3fdb34073d2cc25c265968a695525bc1bf2";
#   }) { subpath = "accelerate-llvm-native"; }
# );
```
