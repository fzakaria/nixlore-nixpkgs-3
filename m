From: "MaxDaten" <MaxDaten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal2nix broken on darwin
Date: Thu, 15 Nov 2018 17:20:58 +0000
Message-ID: <49781.c439119954@nixpkgs.nixlore.dev>
In-Reply-To: <49781@nixpkgs.nixlore.dev>
References: <49781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49781#issuecomment-439119954
X-GitHub-Login: MaxDaten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm interested in fix for that however I don't really have enough knowledge about Nix to know what is the process of release fixes like that.
> I see that PR been merged but what next? should this be available in unstable channel already?

Let's find out together ;) I'm a completly novice to the nix eco-system, but I found some parts:

1. http://howoldis.herokuapp.com/ You can see here, how old the corresponding channels are. For example `nixpkgs-unstable` is currently 2 hours ago. What does this mean? Let's investigate and click the channel.
2. https://releases.nixos.org/nixpkgs/nixpkgs-19.03pre158299.efe6322ce4c You can see the git commit the channel is based on and the corresponding hydra evaluation
3. https://hydra.nixos.org/eval/1488172 Here you see the evaluation of the current channel version. What does this mean? Hydra is building packages continuously based on new git commits and this will update channels regularly. (not sure about the rules when exactly, but there are some test matrices)
4. When search for cabal2nix, I will recieve following for the current `nixpkg-unstable` channel evaluation: https://hydra.nixos.org/eval/1488172?filter=cabal2nix&compare=1488136&full=#tabs-still-succeed

So I assume it should be possible to install cabal2nix (because hydra was able to build it successfully). But maybe hydra differs in the macOS version.

I did following:

```
$ nix-channel --list
nixpkgs-unstable
$ nix-channel --update
$ nix-env -i cabal2nix
```

But this was unsuccessful on my machine.

I'm currently still in the build progress of:

```
$ nix-env -iA 'nixpkgs.haskellPackages.cabal2nix'
```

Not sure what the exact difference between `cabal2nix` and `nixpkgs.haskellPackages.cabal2nix` is.

After clicking here https://hydra.nixos.org/build/83848234 hydra offers a possibility to install from binary cache:

```
nix-env -i /nix/store/ksasgf87kk7289hx4k6fs8xm3n51l0r2-cabal2nix-2.11.1 --option binary-caches https://cache.nixos.org
```

I will try this next.
