From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docbook-xml 4.1.2 doesn't cross compile
Date: Wed, 21 Nov 2018 02:42:27 +0000
Message-ID: <50865.c440508141@nixpkgs.nixlore.dev>
In-Reply-To: <50865@nixpkgs.nixlore.dev>
References: <50865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50865#issuecomment-440508141
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- gnused will alway be included in stdenv.mkDerivation calls. This is part of the common-path all stdenv's share: https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/common-path.nix.
- The propagatedNativeBuildInputs thing looks like a bug in #49417. We shouldn't disallow propagated things as they will end up in /nix-support/propagated-native-build-inputs.
