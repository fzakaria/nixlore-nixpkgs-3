From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] stdenv.mkDerivation: add support for env attrset
Date: Tue, 31 Dec 2019 09:26:12 +0000
Message-ID: <76732.c569895871@nixpkgs.nixlore.dev>
In-Reply-To: <76732@nixpkgs.nixlore.dev>
References: <76732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76732#issuecomment-569895871
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that the type checking in make-derivation.nix is at fault:

https://github.com/NixOS/nixpkgs/blob/9b0cf4d57e7c62136a684f1b5ca9a9b9a601fede/pkgs/stdenv/generic/make-derivation.nix#L319

In the original PR, it was solved by moving the assert inside `env`, which was lazy (f90ca1e0dabcd6acea84e31ef64d37bdcd07b2ac). Here we are checking it much sooner, since there is no nesting. Maybe mapping the asserts over the values themselves would work but it feels like a hack.
