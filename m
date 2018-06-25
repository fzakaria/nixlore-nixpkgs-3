From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] casync: init at 2-152-ge4a3c5e
Date: Mon, 25 Jun 2018 01:36:05 +0000
Message-ID: <42541.c399806982@nixpkgs.nixlore.dev>
In-Reply-To: <42541@nixpkgs.nixlore.dev>
References: <42541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42541#issuecomment-399806982
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42541&attempt_id=7f63c328-7706-453e-b740-bce82ec80323)

The following builds were skipped because they don't evaluate on x86_64-darwin: casync

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
