From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide better defaults for packages with plugins or useful hints
Date: Wed, 16 Apr 2014 16:38:48 +0000
Message-ID: <2021.c40621857@nixpkgs.nixlore.dev>
In-Reply-To: <2021@nixpkgs.nixlore.dev>
References: <2021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2021#issuecomment-40621857
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, found it. `makeOverridable` in `lib/customisation.nix`.
I see a major drawback with this: having to specify `makeOverridable` each time when we want virtually any derivation to be overridable in this manner. Looks like making all the derivations overridable by default is a good thing to do.

Speaking abut binary cache, there are two options:
1. Make Hydra (or whatever is responsible for this) recognise this special attribute `flavours`.
2. Manually add all the flavours to `all-packages.nix` with some bogus names just to have them built.

Option number two sucks, obviously.
