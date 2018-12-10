From: "ottidmes" <ottidmes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allow extending lib with an overlay
Date: Mon, 10 Dec 2018 16:28:35 +0000
Message-ID: <51797.c445878495@nixpkgs.nixlore.dev>
In-Reply-To: <51797@nixpkgs.nixlore.dev>
References: <51797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51797#issuecomment-445878495
X-GitHub-Login: ottidmes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When lib overlays are not injected through NIX_PATH but through NixOS configuration, NixOS will have to evaluate the configuration in order to know what lib to inject into the configuration, resulting in a loop.

Which is why this approach is not being taken.

> A similar loop exists for pkgs, but that typically terminates because the part of the configuration that is demanded to determine pkgs (nixpkgs.*) typically does not depend on pkgs.

Indeed.

> For lib this results in an infinite recursion of evaluation because to evaluate the option that defines the lib overlays, it will already need some of lib.types, lib.mkOption, lib.mkForce, lib.mkIf etc.

Again, which is why this approach is not taken.

> So unlike for example pkgs, lazy evaluation is not sufficient and the cycle must be broken by evaluating part of the configuration with the unextended lib.

If you just mean `nix.nixPath`, than that is a fundamental problem with setting `NIX_PATH` through configuration (e.g. my configuration sets `nixpkgs=`, which already has this problem), otherwise unrelated to the issue at hand.

> What I was trying to convey is that other changes may be worthwhile to try to upstream, but it's your call.

That might very well be, but if I feel my changes are not taken seriously, as for example, it seems to me you have not really looked closely at what I have done and just went with some of your assumptions about overlays, then this does not exactly make me more forthcoming to do so.

But back on topic, I have made a different approach that should still address my initially mentioned problems and should also address the valid feedback you made about the potential impurity it could cause, which I will force push after some more testing.
