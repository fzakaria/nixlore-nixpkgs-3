From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-web-unwrapped, element-desktop: 1.12.33 -> 1.12.38
Date: Fri, 18 Dec 2026 16:27:50 +0000
Message-ID: <592161.c7846570415@nixpkgs.nixlore.dev>
In-Reply-To: <592161@nixpkgs.nixlore.dev>
References: <592161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592161#issuecomment-7846570415
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try adding the following to `element-web-unwrapped`?

```nix
env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
  NX_DAEMON = "false";
  NX_ISOLATE_PLUGINS = "false";
};
```

And changing the build command to:

```nix
faketty pnpm run build --outputStyle=static
```

This should avoid potential Nx daemon and plugin socket issues in the Darwin sandbox and make the build logs more readable.

This worked locally on `aarch64-darwin`, although with sandboxing disabled. We would need another CI run to confirm whether it resolves the sandboxed build failure.
