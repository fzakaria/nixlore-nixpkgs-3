From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add roccat-tools and libgaminggear dependency
Date: Fri, 28 Sep 2018 20:32:31 +0000
Message-ID: <47493.c425557633@nixpkgs.nixlore.dev>
In-Reply-To: <47493@nixpkgs.nixlore.dev>
References: <47493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47493#issuecomment-425557633
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47493&attempt_id=643490a4-de19-4960-b18e-dcb8b990016e)

The following builds were skipped because they don't evaluate on x86_64-darwin: libgaminggear, roccat-tools

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
