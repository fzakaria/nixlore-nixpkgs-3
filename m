From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3ql: 2.21 -> 2.26
Date: Tue, 27 Mar 2018 22:01:24 +0000
Message-ID: <37944.c376690309@nixpkgs.nixlore.dev>
In-Reply-To: <37944@nixpkgs.nixlore.dev>
References: <37944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37944#issuecomment-376690309
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37944&attempt_id=446173d2-ddc5-4e8d-a571-9dfff9b1fcdb)

The following builds were skipped because they don't evaluate on x86_64-darwin: s3ql

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
