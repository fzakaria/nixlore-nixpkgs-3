From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] Add service module and test for Taskserver
Date: Tue, 12 Apr 2016 10:10:20 +0000
Message-ID: <14476.c208830533@nixpkgs.nixlore.dev>
In-Reply-To: <14476@nixpkgs.nixlore.dev>
References: <14476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14476#issuecomment-208830533
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra:

Without the commit:
  `nix-build --check nixos/release.nix -A manual.x86_64-linux  0.73s user 0.08s system 5% cpu 13.574 total`
With the commit:
  `nix-build --check nixos/release.nix -A manual.x86_64-linux  0.75s user 0.09s system 6% cpu 13.556 total`

The reason these times are similar is because `<olink/>`s are looked up only when present and the gathering of the references is done in a separate derivation.
