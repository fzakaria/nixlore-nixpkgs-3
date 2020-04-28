From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-flash: init at 0.8.0
Date: Tue, 28 Apr 2020 16:59:12 +0000
Message-ID: <86221.rc416775018@nixpkgs.nixlore.dev>
In-Reply-To: <86221.patch.943b7425848c@nixpkgs.nixlore.dev>
References: <86221@nixpkgs.nixlore.dev> <86221.patch.943b7425848c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86221#discussion_r416775018
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-flash/default.nix b/pkgs/development/tools/rust/cargo-flash/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rev = "v" + version; 
> +    sha256 = "01zyxbykzbqfy6w0cmhhq10l1qqf4aqxvh4jngj1lqba5r9d7jsc";
> +  };
> +
> +  cargoPatches = [ ./cargo-lock.patch ];
> +  cargoSha256 = "0fpcglng00vfx5643y2dcjik29vl2rz9vv8dx67gnpbkdrhpfxcx";
> +
> +  nativeBuildInputs = [ pkg-config rustfmt ];

Is `rustfmt` an actual build dependency, or is this just used for tests/maintainer scripts/etc.? If any of the latter are actually getting run, this should probably be in `checkInputs` instead; otherwise maybe it could be removed?
