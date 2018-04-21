From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdf4store: mark as broken
Date: Sat, 21 Apr 2018 20:33:27 +0000
Message-ID: <39312.c383327693@nixpkgs.nixlore.dev>
In-Reply-To: <39312@nixpkgs.nixlore.dev>
References: <39312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39312#issuecomment-383327693
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39312&attempt_id=af4aada9-ba8f-4de1-b1a6-fcc3b7c45279)

The following builds were skipped because they don't evaluate on x86_64-darwin: rdf4store

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
