From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package MirageOS
Date: Tue, 13 Oct 2020 19:42:23 +0000
Message-ID: <23955.c707966475@nixpkgs.nixlore.dev>
In-Reply-To: <23955@nixpkgs.nixlore.dev>
References: <23955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23955#issuecomment-707966475
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I remember, the dependencies of a Mirage unikernel are determined at configuration time, which means that a NixOS module for something Mirage would break the no-import-from-derivation rule in Nixpkgs. That may require the Mirage stuff to be hosted outside the main tree, but that's less of an inconvenience these days.

Also, `opam2nix` is probably the better way of managing the dependencies than managing them manually. Opam has good metadata so this should be safe to do.

I believe this implies that to realize a configuration written in Nix would require a derivation that calls `mirage` to generate an Opam package that corresponds to the Nix configuration, processing that package with `opam2nix`, and then building the unikernel from that.
