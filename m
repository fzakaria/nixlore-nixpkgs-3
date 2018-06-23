From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osinfo-db-tools: 1.1.0 -> 1.2.0
Date: Sat, 23 Jun 2018 21:21:27 +0000
Message-ID: <42462.c399711397@nixpkgs.nixlore.dev>
In-Reply-To: <42462@nixpkgs.nixlore.dev>
References: <42462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42462#issuecomment-399711397
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42462&attempt_id=56677d31-fb72-4184-80e5-fe9dd6af93c4)

The following builds were skipped because they don't evaluate on x86_64-darwin: osinfo-db-tools

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
