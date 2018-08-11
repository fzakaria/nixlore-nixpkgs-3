From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: include docker-credential-gcloud script
Date: Sat, 11 Aug 2018 04:15:42 +0000
Message-ID: <44886.c412249468@nixpkgs.nixlore.dev>
In-Reply-To: <44886@nixpkgs.nixlore.dev>
References: <44886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44886#issuecomment-412249468
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44886&attempt_id=89c0e66b-77e2-4193-910d-1132b5ee83a0)

The following builds were skipped because they don't evaluate on aarch64-linux: google-cloud-sdk

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
