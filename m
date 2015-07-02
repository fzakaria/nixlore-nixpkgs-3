From: "sivertb" <sivertb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: Support building with NaCl
Date: Thu, 02 Jul 2015 14:41:50 +0000
Message-ID: <8560.c118054530@nixpkgs.nixlore.dev>
In-Reply-To: <8560@nixpkgs.nixlore.dev>
References: <8560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8560#issuecomment-118054530
X-GitHub-Login: sivertb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched to stdenv_32bit, because some of the toolchain binaries were 32bit, so we need $NIX_CC/nix-support/dynamic-linker-m32 to patch it.

Not sure I follow your point about mkChromiumDerivation. Do you mean build the NaCl plugin in a separate derivation, and keep the main browser common?
