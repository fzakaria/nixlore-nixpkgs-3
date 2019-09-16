From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-bindgen-cli: init at 0.2.51
Date: Mon, 16 Sep 2019 11:34:05 +0000
Message-ID: <67722.c531739721@nixpkgs.nixlore.dev>
In-Reply-To: <67722@nixpkgs.nixlore.dev>
References: <67722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67722#issuecomment-531739721
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dug a bit deeper and the issue probably arises from the fact that `wasm-bindgen-cli-0.2.50-vendor` is a fixed-output derivation. 
This implies, that changing the patch that modifies the `Cargo.lock` does not trigger a rebuild of `wasm-bindgen-cli-0.2.50-vendor`, if a old version with a matching hash is in the store or available from substituters.

So whenever the inputs of `fetchcargo` change (currently `src srcs sourceRoot cargoUpdateHook cargoPatches`), the `cargoSha256` needs to be invalidated.
