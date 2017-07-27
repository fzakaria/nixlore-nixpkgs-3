From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc-wrapper: Hygiene and `set -u`
Date: Thu, 27 Jul 2017 01:21:28 +0000
Message-ID: <27672.c318229498@nixpkgs.nixlore.dev>
In-Reply-To: <27672@nixpkgs.nixlore.dev>
References: <27672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27672#issuecomment-318229498
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 If I'm reading this correctly, won't this cause problems where we use e.g. `NIX_LDFLAGS=$NIX_LDFLAGS:$etc_etc_etc` within a phase, and ditto for within a `nix-shell`?

Your `slurpUnsalted` would, I think, only catch stuff that was defined within the `derivation`'s environment (e.g. set directly as one of the attrs within a call to `mkDerivation`).
