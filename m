From: "drozdziak1" <drozdziak1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Wed, 24 Feb 2021 00:12:09 +0000
Message-ID: <41340.c784623625@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-784623625
X-GitHub-Login: drozdziak1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only skimmed this discussion, but wouldn't it be possible to write something that hardlinks/symlinks nix store packages using minimum hashes? i.e., for `/nix/store/2p2mh4rl8lrlpgkc1lss50csd3gk0l97-home-manager`  and `/nix/store/848yljqxq9zfkfa2x8d93h23ka1mqmkg-home-manager` we could have `2-home-manager` and `8-home-manager`, respectively? This shouldn't hurt the usual lookups by hash and perhaps could exist without ingering in Nix itself. This has some similarities with the profile system so perhaps we might get away with piggy backing that

I am running into this issue from a  chatty `haskell-gi` build
