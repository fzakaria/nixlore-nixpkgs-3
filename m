From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] loop: init at unstable-2018-10-02
Date: Sun, 02 Dec 2018 01:44:50 +0000
Message-ID: <51327.rc238082181@nixpkgs.nixlore.dev>
In-Reply-To: <51327.rc238077196@nixpkgs.nixlore.dev>
References: <51327@nixpkgs.nixlore.dev> <51327.rc238077196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51327#discussion_r238082181
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/loop/default.nix b/pkgs/tools/misc/loop/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo  = "Loop";
> +    rev   = version;
> +    sha256 = "1fhihm32v77rj6r3scwmnvzsivky50g7a1644qrn8pafpjs4zwx5";
> +  };
> +
> +  cargoSha256 = "1ccf8dkswwdbwf9diy0l4vc4i2g05ynhi3w1jg3b2ldrvj0j9m9s";
> +
> +  cargoPatches = [ ./fix_cargo_toml.patch ./fix_cargo_lock.patch ]; # Cargo.lock and Cargo.toml are not aligned

`Cargo.lock` is the only one required to be updated.

The issue is reproducible with `cargo build --frozen`, which `buildRustPackage` uses to ensure reproducibility. Though, the issues is not Nix-specific, and it is desirable to submit the updated lock file upstream. (We could merge the patch into Nixpkgs and include the link to upstream PR, so we don't block this PR.)

FWIW, `Cargo.toml` diff is a noop—if dependency version does not have any operator in it, implicit caret operator is applied: https://doc.rust-lang.org/cargo/reference/specifying-dependencies.html#specifying-dependencies-from-cratesio. That's why `Cargo.toml` is not updated besides `loop-rs` version.
