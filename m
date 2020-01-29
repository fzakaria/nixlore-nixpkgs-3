From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson: cross-compilation breaks when not using callPackage
Date: Wed, 29 Jan 2020 02:05:08 +0000
Message-ID: <67880.c579559187@nixpkgs.nixlore.dev>
In-Reply-To: <67880@nixpkgs.nixlore.dev>
References: <67880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67880#issuecomment-579559187
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is expected. See splice.nix (no link cause on phone sorry). It is evil but I know no alternative other than a big refactor. Without splicing you need to explicitly use `pkgs*` to take packages from the right package set. There's nothing wrong with that, except that it's possible to forget.
