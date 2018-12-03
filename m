From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] loop: init at unstable-2018-10-02
Date: Mon, 03 Dec 2018 22:26:26 +0000
Message-ID: <51327.rc238462789@nixpkgs.nixlore.dev>
In-Reply-To: <51327.rc238077196@nixpkgs.nixlore.dev>
References: <51327@nixpkgs.nixlore.dev> <51327.rc238077196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51327#discussion_r238462789
X-GitHub-Login: k0ral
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

Upstream patch: https://github.com/Miserlou/Loop/pull/40
