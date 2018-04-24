From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librem: 0.5.2 -> 0.5.3
Date: Tue, 24 Apr 2018 19:17:18 +0000
Message-ID: <39421.c384048397@nixpkgs.nixlore.dev>
In-Reply-To: <39421@nixpkgs.nixlore.dev>
References: <39421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39421#issuecomment-384048397
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39421&attempt_id=ef9a9d5f-4131-4d70-a70b-e093ed81e6fc)

The following builds were skipped because they don't evaluate on x86_64-darwin: librem

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
