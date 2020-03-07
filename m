From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages{,_latest,_next}_hardened_ia32Emulation: init
Date: Sat, 07 Mar 2020 12:39:52 +0000
Message-ID: <81943.c596084110@nixpkgs.nixlore.dev>
In-Reply-To: <81943@nixpkgs.nixlore.dev>
References: <81943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81943#issuecomment-596084110
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we could control this feature at boot or runtime, it'd be a no-brainer to make it available and leave it for the admin to decide.

Unfortunately, it seems to be compile time only :(

> Now, I'll grant that there's plenty of room for reasonable disagreement about what an acceptable loss of performance/features is versus hardening, but I for one consider breaking proprietary applications and drivers acceptable.

Counterargument: not having it enabled was also a source of a few issue reports before #79798, namely https://github.com/NixOS/nixpkgs/issues/30702, https://github.com/NixOS/nixpkgs/issues/51097#issuecomment-442619298, https://github.com/NixOS/nixpkgs/issues/58240, https://github.com/NixOS/nixpkgs/issues/67577.

A few other distributions that do ship an optional hardened kernel package also have IA32 emulation enabled:

- https://git.archlinux.org/svntogit/packages.git/tree/trunk/config?h=packages/linux-hardened#n659
- https://git.alpinelinux.org/aports/tree/main/linux-hardened/config-hardened.x86_64?h=3.7-stable#n764
