From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve sequoia package expression
Date: Tue, 06 Aug 2019 16:41:40 +0000
Message-ID: <65724.c518749257@nixpkgs.nixlore.dev>
In-Reply-To: <65724@nixpkgs.nixlore.dev>
References: <65724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65724#issuecomment-518749257
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace I gave a full test drive to the new version of the expression with the phases nullified and it doesn't seem to be working now, similarly to what [you've experienced](https://github.com/NixOS/nixpkgs/pull/65724#issuecomment-518162291). I'll explain:

First of all, it doesn't seem to be performing the tests anymore  with the `checkPhase` nullified - it jumps from the `buildPhase` to the `installPhase` right away.

Secondly, not surprisingly, `installFlags` contains (can be tested even in a `nix-shell`) `$PYTHONPATH` literally, meaning again a `placeholder` should be used. However, even with that, it fails to find the `setuptools` module during the `installPhase`. Note that I've added `pythonPackages.setuptools` to the `checkInputs` as @jonringer has suggested and  `$PYTHONPATH` contains it (according to a `nix-shell` test). I've checked the value of `$installFlags` inside a `nix-shell` and it's:

```
PYTHONPATH=/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9/lib/python3.7/site-packages:/0a1l6pnmbpppch4cxsrnvz3vigh26xkarvd7khbqa1g4sb582nn9
```

Where's the `/nix/store/` part of these paths? Why are there only two components?

I'm really tempted towards reverting back [your patch](https://github.com/NixOS/nixpkgs/pull/65724#issuecomment-518162291).
