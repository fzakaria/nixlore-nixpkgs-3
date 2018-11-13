From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binfmt_misc support for cross compiling
Date: Tue, 13 Nov 2018 23:58:35 +0000
Message-ID: <33553.c438484850@nixpkgs.nixlore.dev>
In-Reply-To: <33553@nixpkgs.nixlore.dev>
References: <33553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33553#issuecomment-438484850
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am thinking it is not a good idea to integrate binfmt_misc into Nixpkgs. I don't think we want Nixpkgs to depend on any particular kernel feature or that it has been configured properly. However, I think something like "exeWrapper" I've started in #50212 could be very useful. We want to make this opt-in for package that really need to run code as build time.

I do think it would be cool to make boot.binfmtMiscRegistrations easier to use. Something like "boot.emulatedSystems" where you could list off arbitrary systems like so:

```
boot.emulatedSystems = [
  lib.systems.examples.aarch64-multiplatform
  lib.systems.examples.mingwW64
];
```

And it can figure out all of the right parts to configure things correctly. We would have to keep track of magic numbers in addition to the exeWrapper for each system, but I don't think it would be too bad. We could also add each of these to extraSystems in the nix.conf file!
