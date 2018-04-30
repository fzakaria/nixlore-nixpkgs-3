From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] encfs: 1.9.4 -> 1.9.5
Date: Mon, 30 Apr 2018 23:34:22 +0000
Message-ID: <39772.c385559418@nixpkgs.nixlore.dev>
In-Reply-To: <39772@nixpkgs.nixlore.dev>
References: <39772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39772#issuecomment-385559418
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39772&attempt_id=0d145904-00b9-4f36-86ea-f75e8571903a)

The following builds were skipped because they don't evaluate on x86_64-darwin: encfs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
