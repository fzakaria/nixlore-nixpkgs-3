From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS config option to disable networking entirely
Date: Thu, 18 Jul 2019 07:54:24 +0000
Message-ID: <63541.c512707299@nixpkgs.nixlore.dev>
In-Reply-To: <63541@nixpkgs.nixlore.dev>
References: <63541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63541#issuecomment-512707299
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jameysharp I think if you patch all services that somehow require networking you'd be playing whack-a-mole and it's easy to make a mistake and disable a module which can actually be useful without networking for some obscure use case.

Instead I'd:
1) Make a best effort in disabling the networking itself (so networkd and network scripts _should_ behave according to `services.networking.enable`). Other modules that manage interfaces should probably be disabled too, like VPN modules. This approach limits the scope and makes it easier to reason about whether the module should make notice of `networking.enable`.
2) Add assertions to limit truly impossible configurations (your check of units that require `networking.target` and friends was good; unfortunately that doesn't cover cases of `systemd.packages` and upstream units).

Other networking services like `resolved` could just be left alone - even if someone enables them they just run idle. This corresponds to other cases like `services.xserver.enable` and various modules that de-facto need X11 but are harmless without it (even desktop environments!).

Finally, one shouldn't use `mkForce` in a module; this function exists precisely to enable people who know what are they doing to build even the craziest of configurations.

EDIT: Also, services like `resolvconf` which cannot usually be disabled should also disable themselves if networking is disabled, but this is an edge case.
