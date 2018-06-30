From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eolie: 0.9.16 -> 0.9.35
Date: Sat, 30 Jun 2018 12:50:37 +0000
Message-ID: <42813.c401539305@nixpkgs.nixlore.dev>
In-Reply-To: <42813@nixpkgs.nixlore.dev>
References: <42813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42813#issuecomment-401539305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42813&attempt_id=64fbdd7e-1b40-46d8-994e-325c006e2b17)

The following builds were skipped because they don't evaluate on x86_64-darwin: eolie

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
