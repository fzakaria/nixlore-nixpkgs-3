From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove NIX_CFLAGS_COMPILE where possible
Date: Fri, 26 Jun 2026 09:49:37 +0000
Message-ID: <79303.c4808422346@nixpkgs.nixlore.dev>
In-Reply-To: <79303@nixpkgs.nixlore.dev>
References: <79303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79303#issuecomment-4808422346
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it can help others, to add flags to `BINDGEN_EXTRA_CLANG_ARGS`, `NIX_CFLAGS_COMPILE` is the only envvar proposed:
https://github.com/NixOS/nixpkgs/blob/c43d9bd03474a0a2e5c8b87b1b175423f4847547/pkgs/build-support/rust/hooks/rust-bindgen-hook.sh#L9
But this can be done with:
```nix
preConfigure = ''
  BINDGEN_EXTRA_CLANG_ARGS+=" $(pkg-config opus --cflags)"
'';
```
Besides, I am not able to check with `NIX_DEBUG=1`, but `$NIX_CFLAGS_COMPILE` seems to be appended twice
1. in `BINDGEN_EXTRA_CLANG_ARGS` in `populateBindgenEnv` (as seen above);
2. and in `bindgen`'s command line arguments:
https://github.com/NixOS/nixpkgs/blob/410a3a0797f45e9306d8b7b6c4491ab09973afbe/pkgs/development/tools/rust/bindgen/wrapper.sh#L32
