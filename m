From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Freeform modules
Date: Fri, 21 Aug 2020 21:19:00 +0000
Message-ID: <82743.c678515720@nixpkgs.nixlore.dev>
In-Reply-To: <82743@nixpkgs.nixlore.dev>
References: <82743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82743#issuecomment-678515720
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more instances of this change finding mistakes/hacks:
- @evanjs reported newly getting an internal module system error because of an invalid option declaration. The code/fix: https://github.com/evanjs/nixos_cfg/commit/8471f10ebf43ecdb16dbcab11bbcc6ed5833ade3
- @alexarice reported their kind of hacky module evaluation newly failing and their fix: https://github.com/alexarice/nixmacs/commit/84f0daea2cdc42c3dd67c3a7491ef04de4370235. After discussing it with them, it looks like freeform modules are actually exactly what could make it work non-hackily.
- @samueldr reported this change detecting an option assignment for an option that didn't exist anymore, the fix: https://github.com/NixOS/mobile-nixos/pull/194/commits/1ba61f1860283efe0e2898956441356fe6302163

I have opened https://github.com/NixOS/nixpkgs/pull/95932 to add release note entries for the feature and the backwards incompatibility this introduces.
