From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapnik: add optional PostgreSQL dependency for PostGIS input
Date: Thu, 20 Apr 2017 19:09:12 +0000
Message-ID: <25063.c295862701@nixpkgs.nixlore.dev>
In-Reply-To: <25063@nixpkgs.nixlore.dev>
References: <25063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25063#issuecomment-295862701
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your contribution! I am for either renaming the option to `enablePostgresql` (this seems to be the most nix like of `use…`, `with…`, `…Support`) or just having a `postgresql ? null` option. That way one can easily pick the desired PostgreSQL version without overriding the derivation. Since picking a specific PostgreSQL version is quite common and we always keep ~5 versions around in nixpkgs I'm in favor of the later option.
