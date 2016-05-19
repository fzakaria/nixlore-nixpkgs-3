From: "ocamlpro-Hufschmitt" <ocamlpro-Hufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocp-build: 1.99.9-beta -> 1.99.16-beta
Date: Thu, 19 May 2016 11:05:43 +0000
Message-ID: <15553.c220293620@nixpkgs.nixlore.dev>
In-Reply-To: <15553@nixpkgs.nixlore.dev>
References: <15553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15553#issuecomment-220293620
X-GitHub-Login: ocamlpro-Hufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With ocp-build comes a few findlib packages (installed in `$out/lib/ocaml/ocplib-*` iirc). Building ocp-build whith `buildOcaml` instead of `stdenv.mkDerivation` sets the correct configuration flags to install "META" file required by findlib in the correct directory, so that those packages can be used.
