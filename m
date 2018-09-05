From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage, fetchcargo: optionally use the real config from cargo vendor
Date: Wed, 05 Sep 2018 12:14:31 +0000
Message-ID: <45889.c418708320@nixpkgs.nixlore.dev>
In-Reply-To: <45889@nixpkgs.nixlore.dev>
References: <45889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45889#issuecomment-418708320
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To repeat my comment so it will not get lost:
The best long-term solution would be if we have a script with a toml parser (e.x.: python), that reads the generated cargo config and produces new cargo config for the fixed-output derivation. That way we can control the output and can ensure its stability across different versions of cargo-vendor.
