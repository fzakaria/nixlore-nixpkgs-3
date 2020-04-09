From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add peertube
Date: Thu, 09 Apr 2020 16:19:26 +0000
Message-ID: <84189.c611617958@nixpkgs.nixlore.dev>
In-Reply-To: <84189@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189#issuecomment-611617958
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, as promised @matthiasbeyer , I finished to repackage peertube to latest version (v2.1.1). You can find it there:
https://git.immae.eu/?p=perso/Immae/Config/Nix.git;a=tree;f=pkgs/webapps/peertube;h=74a7ca515c74a90d6ab5de3979cf305d97e8d331;hb=b639cc33725fed62988b616909843bea7f7aebe3
(note that it changed completely, you should update all files)

I addressed the issue of the yarn2nix package as pointed by @mkg20001 . I also greatly improved (in my opinion) the packaging (also thanks to upstream/yarn2nix improvements I admit)

If I am remaining as maintainer of the package, I would like to keep the ldap / sendmail flags for the package (depending on wether it is in accordance with nixpkgs guidelines of course). The default version will build vanillia peertube, while ldap or sendmail flag would add the patches implementing the named feature. Note that they will be supported upstream at some point, so it’s just a way to have the feature before they’re implemented upstream.

About the "light" flag I don’t really know what to do. Peertube comes with a bunch of translations, which will be all built by default, but it will take *hours* to build them. The light=true version will build only English, and the light="fr-FR" will build English + the given language (The peertube build script only support French, but I patched it to accept anything). Same here, I don’t really know what is the best option to build / according to the guidelines.
