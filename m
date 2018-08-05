From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compcert: 3.2 -> 3.3
Date: Sun, 05 Aug 2018 17:38:12 +0000
Message-ID: <44512.c410535680@nixpkgs.nixlore.dev>
In-Reply-To: <44512@nixpkgs.nixlore.dev>
References: <44512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44512#issuecomment-410535680
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44512&attempt_id=0cdaf1e8-056f-4a50-bb8d-973a0f54ed3e)

The following builds were skipped because they don't evaluate on x86_64-darwin: compcert

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
