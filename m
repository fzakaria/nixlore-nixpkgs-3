From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustCrate: overridable stdenv, and propagatedBuildInputs
Date: Wed, 01 May 2019 11:44:30 +0000
Message-ID: <58212.c488263357@nixpkgs.nixlore.dev>
In-Reply-To: <58212@nixpkgs.nixlore.dev>
References: <58212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58212#issuecomment-488263357
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I don't think there's anything really requiring work besides nettle, but I noticed a few problems when I started packaging the latest Pijul, due to the fact that Rust doesn't generate the same Cargo.lock for all featuresets (due to optional dependencies). I've published Carnix 0.10.1 onto crates.io last week, but haven't yet had the time to package it to nixpkgs yet. Also, I believe we need a giant common Cargo.lock in nixpkgs itself, which could be parsed more easily, and from which we could regenerate the nix expression.
