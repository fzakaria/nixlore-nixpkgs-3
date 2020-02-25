From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchCargoTarball: backport to 20.03
Date: Tue, 25 Feb 2020 23:58:45 +0000
Message-ID: <79981.c591149022@nixpkgs.nixlore.dev>
In-Reply-To: <79981@nixpkgs.nixlore.dev>
References: <79981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79981#issuecomment-591149022
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per suggestion, let's wait until https://github.com/NixOS/nixpkgs/pull/80262 makes its way through staging and over to master, which fixes custom patches for Cargo.lock files.

As it currently stands, the implementation works fine for anything that has a Cargo.lock file out of the gate, but there are ~20 packages in Nix that use custom crate mutations outside of the `src` attribute.  These work fine on the legacy fetcher, but they need https://github.com/NixOS/nixpkgs/pull/80262 before they can be upgraded cleanly to the newer one.
