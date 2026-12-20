From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-web-unwrapped, element-desktop: 1.12.33 -> 1.12.38
Date: Sun, 20 Dec 2026 23:46:15 +0000
Message-ID: <592161.c7896955694@nixpkgs.nixlore.dev>
In-Reply-To: <592161@nixpkgs.nixlore.dev>
References: <592161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592161#issuecomment-7896955694
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The underlying error now with `element-desktop` is:

```
NX   Failed to load 3 default Nx plugin(s):
Plugin worker exited (exit code 1) before the connection was established.
```

Could you apply the following to `element-desktop` as well?

```nix
env = {
  ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
}
// lib.optionalAttrs stdenv.hostPlatform.isDarwin {
  NX_DAEMON = "false";
};

preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
  patchShebangs apps/*/node_modules/.bin packages/*/node_modules/.bin
'';
```

Also the faketty command in `electron-web-unwrapped` should be changed back to:

```nix
faketty pnpm run build
```

There are also other packaging issues on Darwin:

- Upstream now explicitly checks ASAR integrity, conflicting with our existing substitution disabling it.
- `plutil` is unavailable in the sandbox. Python's `plistlib` can be used instead.
- The Nix-built Seshat binary needs to replace the platform-specific binary before electron-builder runs, preserving ASAR integrity.
