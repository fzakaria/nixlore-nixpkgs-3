From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-flash: init at 0.8.0
Date: Tue, 28 Apr 2020 17:33:58 +0000
Message-ID: <86221.rc416797549@nixpkgs.nixlore.dev>
In-Reply-To: <86221.rc416775018@nixpkgs.nixlore.dev>
References: <86221@nixpkgs.nixlore.dev> <86221.rc416775018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86221#discussion_r416797549
X-GitHub-Login: wucke13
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

```
error: failed to run custom build command for `probe-rs v0.6.2`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/probe-rs-d89c7bfce87f839f/build-script-build` (exit code: 101)
--- stderr
thread 'main' panicked at 'Failed to run rustfmt: Os { code: 2, kind: NotFound, message: "No such file or directory" }', /build/cargo-flash-0.6.0-vendor.tar.gz/probe-rs/build.rs:23:5
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

builder for '/nix/store/0xxncag0sfxc8kqiiwc6m5zlslrrd9xm-cargo-flash-0.6.0.drv' failed with exit code 101
error: build of '/nix/store/0xxncag0sfxc8kqiiwc6m5zlslrrd9xm-cargo-flash-0.6.0.drv' failed
```

If I interprete https://github.com/probe-rs/probe-rs/blob/master/probe-rs/build.rs#L21 correctly, this indeed is an actual build dependency.
