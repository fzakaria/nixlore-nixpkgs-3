From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskell: Split boot libraries into individual outputs (take 2)
Date: Wed, 11 Jul 2018 18:52:32 +0000
Message-ID: <43070.c404273814@nixpkgs.nixlore.dev>
In-Reply-To: <43070@nixpkgs.nixlore.dev>
References: <43070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43070#issuecomment-404273814
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTR here is another bug:
`rts` is very special in that it doesn’t have a version so its config file `rts.conf` (without `-version`) doesn’t match the regex I currently use, so it doesn’t get copied and the `rts` output ends up being empty which, in turn, means that packages that depend on it won’t build as `package.conf.d/*.conf` used to populate pkgdb matches no files and thus fails.
Looks like `rts` needs to be special-cased.
