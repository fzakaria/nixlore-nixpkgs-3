From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: remove `res.` (next stage super)
Date: Sat, 02 Feb 2019 20:47:13 +0000
Message-ID: <55061.c459997882@nixpkgs.nixlore.dev>
In-Reply-To: <55061@nixpkgs.nixlore.dev>
References: <55061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55061#issuecomment-459997882
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's the other way around, `res.pcre` is *not* the bootstrap package. This is probably because stdenv overrides are applied after `all-packages.nix`, so `res.pcre` bypasses it. This change then has the side affect of avoiding a pointless rebuild of pcre.
