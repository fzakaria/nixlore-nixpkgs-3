From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Sun, 23 Sep 2018 13:36:28 +0000
Message-ID: <47159.c423817054@nixpkgs.nixlore.dev>
In-Reply-To: <47159@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#issuecomment-423817054
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eqyiel I was giving this another run, together with https://github.com/NixOS/nixpkgs/pull/47220 I got nextcloud 14 to be installed, backed by a MySQL server :-)

I didn't yet test redis and memcached, but can we use `php72Packages`? It seems to be supported in both nextcloud 13 and 14, according to their docs: https://docs.nextcloud.com/server/14/admin_manual/installation/source_installation.html

We could then also stop setting `services.phpfpm.phpPackage`, as it points to pkgs.php (which points to pkgs.php72 currently), or set it to pkgs.php72 there, too.
Personally, I'd prefer to not set it in nextcloud at all, as the module seems to be written with still supporting other phpfpm pools, so the decision shouldn't be done in the nextcloud module.
