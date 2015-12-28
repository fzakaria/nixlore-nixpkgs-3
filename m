From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A mechanism to make configuration assertions about NixOS configurations
Date: Mon, 28 Dec 2015 01:09:28 +0000
Message-ID: <11911.c167452520@nixpkgs.nixlore.dev>
In-Reply-To: <11911@nixpkgs.nixlore.dev>
References: <11911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11911#issuecomment-167452520
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp 

I linked to a couple of possible examples, mostly around security. As someone configuring my NixOS system, I would like to ensure that regardless of any possible weird module interactions (who knows, someone might have accidentally screwed up a module to disable the firewall), my system meets some basic requirements (like having a firewall enabled, ping disabled, etc.). More elaborate versions of that would be a "package" of assertions roughly like the [CIS guidelines](https://github.com/NixOS/nixpkgs/issues/11790) (where those sorts of things apply to NixOS), possibly parametrized.

@peti I had no idea about that!

The main two points I'm not sure about from my earlier list:
1. A way of packaging up (and abstracting over) sets of predicates so that we can share and name groups of predicates for common needs.
2. No way for modules to override these predicates (unlike most NixOS module stuff which can be changed from anywhere).

For 1, I guess we can just use regular Nix values (or functions) to package up (parametrized) lists of assertions?
For 2, I guess using `mkForce` or a higher `mkOverride` on my `assertions` would prevent anyone from trying to hide shady behavior?

Is there also a way to make assertions about the generated system config before we switch into it?
