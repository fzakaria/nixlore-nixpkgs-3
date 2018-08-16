From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqldeveloper: simplify, add darwin support
Date: Thu, 16 Aug 2018 10:18:09 +0000
Message-ID: <45110.c413496134@nixpkgs.nixlore.dev>
In-Reply-To: <45110@nixpkgs.nixlore.dev>
References: <45110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45110#issuecomment-413496134
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45110&attempt_id=2dd862f8-62a9-4f2c-b867-76a5504db411)

The following builds were skipped because they don't evaluate on x86_64-linux: sqldeveloper

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
