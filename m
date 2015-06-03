From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: set certificate location
Date: Wed, 03 Jun 2015 06:19:11 +0000
Message-ID: <8121.c108207899@nixpkgs.nixlore.dev>
In-Reply-To: <8121@nixpkgs.nixlore.dev>
References: <8121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8121#issuecomment-108207899
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for non-chrooted builds... in our master gnutls detects CA file location **at configure time**. On Hydra it's chrooted, so it finds nothing and uses a default path not populated on NixOS (`/etc/ssl/cert.pem`, if I read the script correctly). Therefore, I did this quick PR to remove the impurity and to make it work at least on NixOS (and some other distros using the same path, e.g. Ubuntu).

Do I understand correctly that the only point of improvement against current openssl state (`$SSL_CERT_FILE`) would be to better support running on non-nixos? It seems easiest to patch the implementations to e.g. try a few common `/etc` locations _at runtime_ if that variable isn't present. I can't see a benefit in rebuilding because of a CA change.
