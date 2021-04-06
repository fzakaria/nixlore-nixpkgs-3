From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add further targets to rustc?
Date: Tue, 06 Apr 2021 09:38:01 +0000
Message-ID: <70238.c813980717@nixpkgs.nixlore.dev>
In-Reply-To: <70238@nixpkgs.nixlore.dev>
References: <70238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70238#issuecomment-813980717
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that @Ericson2314 did a related PR in #95542, although it is unclear to me how I use that to build a `rustc` that supports a `wasm32` target, ideally in addition to the host target, i.e. how to replicate the hack in https://github.com/NixOS/nixpkgs/issues/70238#issuecomment-603748509 (which unsurprisingly broke at some point since then)

I tried
```
pkgs.rustPlatform.buildRustPackage {
  (...)
  target = "wasm32-unknown-unknown";
}
```
as advised in https://nixos.org/manual/nixpkgs/stable/, section “Building a crate for a different target”, but I still get an ELF binary out.
