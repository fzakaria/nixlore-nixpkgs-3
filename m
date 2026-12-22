From: "payaops" <payaops@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dictator: init at 5055
Date: Tue, 22 Dec 2026 20:15:17 +0000
Message-ID: <605890.rc5023322172@nixpkgs.nixlore.dev>
In-Reply-To: <605890.rc5016988071@nixpkgs.nixlore.dev>
References: <605890@nixpkgs.nixlore.dev> <605890.rc5016988071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605890#discussion_r5023322172
X-GitHub-Login: payaops
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dictator/package.nix b/pkgs/by-name/di/dictator/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    url = "https://osx.telegram.org/updates/Dictator-${finalAttrs.version}.dmg";
> +    hash = "sha256-0Kc94WXQlLdsGVPaxzkGlDnaXi9rVdWmoCqtJHV9HOc=";
> +  };
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  sourceRoot = ".";

removing sourceRoot breaks the build, dmg has two folders

```
Running phase: unpackPhase
unpacking source archive /nix/store/8mq12grlv9nzp5y07vbm6s1z5c5g8qym-Dictator-5055.dmg
unpacker produced multiple directories
```

Tested with Claude Code (claude-opus-5-6)
