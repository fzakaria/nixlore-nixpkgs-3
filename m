From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxPackages.tor-browser*, tor-browser-bundle: remove
Date: Sat, 11 Jan 2020 10:51:19 +0000
Message-ID: <77452.c573305647@nixpkgs.nixlore.dev>
In-Reply-To: <77452@nixpkgs.nixlore.dev>
References: <77452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77452#issuecomment-573305647
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sanity

You assume old `tor-browser`, my reasoning assumes `tor-browser` version 9.0.4, like in #77507.

> maintaining all the different flavours in the firefox expression has become a huge maintenance burden

IceCat takes literally two conditionals in `common.nix`, TorBrowser takes a bunch, but almost all of them are localized in `configureFlags` and `buildInputs`. Most of the burden there comes from different versions of the `firefox` itself, IceCat and TorBrowser burdens are uber-tiny compared to what they provide, IMHO.

Anyway, see #77507.
