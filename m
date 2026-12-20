From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-web-unwrapped, element-desktop: 1.12.33 -> 1.12.38
Date: Sun, 20 Dec 2026 20:25:18 +0000
Message-ID: <592161.c7893929964@nixpkgs.nixlore.dev>
In-Reply-To: <592161@nixpkgs.nixlore.dev>
References: <592161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592161#issuecomment-7893929964
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to reproduce this locally with `sandbox = relaxed` on `aarch64-darwin`.

The underlying error is:

```
packages/module-api/node_modules/.bin/vite: line 30: sed: command not found
packages/shared-utils/node_modules/.bin/vite: line 30: sed: command not found
```

`pnpmConfigHook` only patches the shebangs in the root `node_modules`, leaving the workspace scripts using Darwin's `/bin/sh`.

Could you try the following in `element-web-unwrapped`?

```nix
env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
  NX_DAEMON = "false";
};

preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
  patchShebangs apps/*/node_modules/.bin packages/*/node_modules/.bin
'';
```

[Cherry Studio](https://github.com/NixOS/nixpkgs/blob/dd25b71a7494e545776d63deec7f8c9cc8c23f86/pkgs/by-name/ch/cherry-studio/package.nix#L150-L155) has a workaround for the exact same issue.

You can also drop `NX_ISOLATE_PLUGINS` and revert the build command back to `faketty pnpm run build`.

I've tested that `element-web` builds successfully with these changes under `sandbox = relaxed` locally, but I will rerun the `nixpkgs-review` after.
