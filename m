From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbpfan: 2.0.2 -> 2.1.0
Date: Thu, 20 Sep 2018 15:41:40 +0000
Message-ID: <46998.c423231697@nixpkgs.nixlore.dev>
In-Reply-To: <46998@nixpkgs.nixlore.dev>
References: <46998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46998#issuecomment-423231697
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46998&attempt_id=c14282dc-0750-4215-9a19-99b00078be03)

The following builds were skipped because they don't evaluate on x86_64-darwin: mbpfan

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
