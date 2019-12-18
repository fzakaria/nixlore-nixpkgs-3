From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env -qa shows unfree software
Date: Wed, 18 Dec 2019 18:57:19 +0000
Message-ID: <74622.c567164330@nixpkgs.nixlore.dev>
In-Reply-To: <74622@nixpkgs.nixlore.dev>
References: <74622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74622#issuecomment-567164330
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A related issue with (1) is that when we do things like `name = assert validity.handled; attrs.name` we modify the string context so that Nix thinks that the source position of a derivation is in pkgs/stdenv/generic/make-derivation.nix instead of where mkDerivation is actually called.
