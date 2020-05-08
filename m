From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] acme-dns: init at 0.8
Date: Fri, 08 May 2020 18:15:45 +0000
Message-ID: <83474.c625948155@nixpkgs.nixlore.dev>
In-Reply-To: <83474@nixpkgs.nixlore.dev>
References: <83474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83474#issuecomment-625948155
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased with some tweaks to the hardening options; `systemd-analyze security acme-dns.service` before:

> → Overall exposure level for acme-dns.service: 2.3 OK 🙂

and after:

> → Overall exposure level for acme-dns.service: 1.5 OK 🙂

This is still technically 0.2 higher than it should be, since `ProtectClock` is redundant with the other hardening settings, but even explicitly setting it didn't fix it. I'm not sure why (maybe our systemd disables `ProtectClock` somehow, or maybe there's some clash with other options?), but I filed https://github.com/systemd/systemd/issues/15758. (That said, it's still 0.6 lower than any other service on my system!)

I also tried moving over to `buildGoPackage`/`vgo2nix` per https://github.com/NixOS/nixpkgs/issues/84826, but ran into https://github.com/nix-community/vgo2nix/issues/39.

cc @NixOS/acme; how do we want to handle this PR? Most of it is entirely independent from the ACME client implementation, the parts that aren't largely consist of changing behaviour in acme-dns-specific code paths, and even those parts are independent enough that they would remain largely the same after any rewrite of the client module. I can understand not having much appetite for increased functionality and complexity in the module until it's in better shape, but I'm unclear on how actively that's being worked on. I'd certainly be happy to update the client integration here to work better with a reworked client module, but it feels unfortunate to block improvements that shouldn't change the behaviour for common configurations if nobody's actively working on a concrete refactor.

Right now we recommend a BIND setup in the manual that is probably a lot less secure than this and certainly a lot more fuss. It'd be possible to land the server module without any of the client integration and let people set it up themselves with lego, but as I explained in https://github.com/NixOS/nixpkgs/pull/83474#discussion_r411509158, the user experience of this is so bad that I find it hard to recommend. I'm totally fine if we decide it's best to wait to integrate this, just want to make sure we come to a concrete decision and that we're not all collectively waiting on each other.

@GrahamcOfBorg test acme acme-dns
