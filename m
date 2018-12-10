From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allow extending lib with an overlay
Date: Mon, 10 Dec 2018 16:16:08 +0000
Message-ID: <51797.c445873783@nixpkgs.nixlore.dev>
In-Reply-To: <51797@nixpkgs.nixlore.dev>
References: <51797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51797#issuecomment-445873783
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When lib overlays are not injected through NIX_PATH but through NixOS configuration, NixOS will have to evaluate the configuration in order to know what `lib` to inject into the configuration, resulting in a loop.
A similar loop exists for `pkgs`, but that typically terminates because the part of the configuration that is demanded to determine `pkgs` (`nixpkgs.*`) typically does not depend on `pkgs`.
For `lib` this results in an infinite recursion of evaluation because to evaluate the option that defines the `lib` overlays, it will already need some of `lib.types`, `lib.mkOption`, `lib.mkForce`, `lib.mkIf` etc. So unlike for example `pkgs`, lazy evaluation is not sufficient and the cycle must be broken by evaluating part of the configuration with the unextended `lib`.

> Quite the contrary

What I was trying to convey is that other changes may be worthwhile to try to upstream, but it's your call.
