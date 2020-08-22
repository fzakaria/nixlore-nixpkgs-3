From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Possible to exclude some package from environment.systemPackages?
Date: Sat, 22 Aug 2020 16:13:03 +0000
Message-ID: <32405.c678659550@nixpkgs.nixlore.dev>
In-Reply-To: <32405@nixpkgs.nixlore.dev>
References: <32405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32405#issuecomment-678659550
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My goal *was* to create a minimal NixOS image, since a LXC image with nginx was about 600 MB!

I asked where the default packages are defined: https://discourse.nixos.org/t/where-are-default-programs-defined/7757/4

Answer: https://github.com/NixOS/nixpkgs/blob/e0ece5aebe886d11c9e14f054e0af3cec3a60636/nixos/modules/config/system-path.nix#L10-L45

And how to overwrite that with an empty list. There seem to be no solution right now, but this issue seem related.

My idea is to add a new option `environment.defaultPackages` with packages a user would expect from a minimal linux. But they can just overwrite it `environment.defaultPackages = [];`. But that needs to be tested and should not break the system!

I guess in best case `requiredPackages` would not exist, since it defines dependencies implicitly. At least it should not contain packages that are actually not required. So `defaultPackages` is needed. `environment.systemPackages` can just be empty then.

I removed 3 items from `requiredPackages` and it turned out that some packages had implicit dependencies on them. https://github.com/NixOS/nixpkgs/pull/91213

@Infinisil your proposed overwriting mechanic seems very complicated and not userfriendly. Something named `systemPackageAttrs` is not self explaining to new NixOS users. I would prefer that we have a list like `defaultPackages` and remove items from the list. That should be intuitive to anyone.

I would add such changes for 21.03, so we have enough time to test it.

What to you think?
