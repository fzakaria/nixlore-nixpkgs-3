From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: add binaryTarball derivation
Date: Tue, 05 Feb 2019 19:19:42 +0000
Message-ID: <51626.c460767916@nixpkgs.nixlore.dev>
In-Reply-To: <51626@nixpkgs.nixlore.dev>
References: <51626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51626#issuecomment-460767916
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO this is not the right approach since:

* It duplicates code from Nix's `release.nix`.

* It adds a non-package derivation to Nixpkgs, so it clutters the package list (e.g. `nix-binary-tarball` will show up in `nix-env -qa`).
