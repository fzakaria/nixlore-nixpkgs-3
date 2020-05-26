From: "sauyon" <sauyon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Tue, 26 May 2020 22:07:20 +0000
Message-ID: <73795.c634306210@nixpkgs.nixlore.dev>
In-Reply-To: <73795@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-634306210
X-GitHub-Login: sauyon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think caches are versioned and therefore shouldn't be an issue, but configuration is.

I actually think fonts.conf should be part of the derivations, as they're not meant to be edited anyway. We'd need to patch it so that it reads from `/etc/fonts/conf.d` or maybe `/etc/fonts/version/conf.d` instead, but that should be easy enough.

For non-nixos, ideally there would be some way of specifying the system fontconfig version, which would then cause that version of fontconfig to read from the default `/etc/fonts/` directory.

I don't actually think there's a problem with a generated `fonts.conf` as long as it's contained within the derivation.

Issues may arise when font configurations require a certain version of fontconfig, and might require dumping multiple symlinks into etc for every `/version`, which doesn't seem very clean. Ideally those fonts would install only the config files for the current version of fontconfig, and only install the older config versions if those versions of fontconfig are installed, but that seems rather difficult to do in practice.

Was there any work done to upstream versioned configs?
