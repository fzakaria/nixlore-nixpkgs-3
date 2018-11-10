From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-compute-engine: 20180905 -> 20181011
Date: Sat, 10 Nov 2018 03:16:58 +0000
Message-ID: <50110.c437554196@nixpkgs.nixlore.dev>
In-Reply-To: <50110@nixpkgs.nixlore.dev>
References: <50110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50110#issuecomment-437554196
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50110&attempt_id=89441707-d959-4f30-9220-ec2c4b26b90d)

The following builds were skipped because they don't evaluate on x86_64-darwin: google-compute-engine

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
