From: "MaxDaten" <MaxDaten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal2nix broken on darwin
Date: Fri, 23 Nov 2018 21:23:46 +0000
Message-ID: <49781.c441319475@nixpkgs.nixlore.dev>
In-Reply-To: <49781@nixpkgs.nixlore.dev>
References: <49781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49781#issuecomment-441319475
X-GitHub-Login: MaxDaten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, 

currently still problems:

```
$ nix-channel --list                                                                                                                                                                                                
nixpkgs https://nixos.org/channels/nixpkgs-unstable
$ nix-channel --update
$ nix-env -p ~/.nix-defexpr/channels -q                                                                                                                                                                             
nixpkgs-19.03pre159739.3ae0407d3c9
```

and calling:

```
$ nix-env -iA nixpkgs.cabal2nix
```

Results:

```
running test tests/nix-copy-ssh.sh... [PASS]
2 out of 53 tests failed 
make: *** [mk/tests.mk:12: installcheck] Error 1
builder for '/nix/store/4j4v6iw5fbddjh1nq7w9i1cq7s7l2wb3-nix-2.1.3.drv' failed with exit code 2
cannot build derivation '/nix/store/11yc51mgp1sazp20ajra5h0frw5r4pby-cabal2nix-2.11.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/11yc51mgp1sazp20ajra5h0frw5r4pby-cabal2nix-2.11.1.drv' failed
```

See the attached log:
[log.txt](https://github.com/NixOS/nixpkgs/files/2611747/log.txt)
