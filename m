From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arangodb: 3.3.7 -> 3.3.8
Date: Tue, 01 May 2018 07:50:30 +0000
Message-ID: <39800.c385619182@nixpkgs.nixlore.dev>
In-Reply-To: <39800@nixpkgs.nixlore.dev>
References: <39800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39800#issuecomment-385619182
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39800&attempt_id=a43b1f4c-76a6-4cc2-8a9a-c6d1bdb877e4)

The following builds were skipped because they don't evaluate on x86_64-darwin: arangodb

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
