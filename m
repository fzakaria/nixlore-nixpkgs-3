From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peek: 1.2.2 -> 1.3.0
Date: Wed, 28 Mar 2018 08:38:58 +0000
Message-ID: <37977.c376807606@nixpkgs.nixlore.dev>
In-Reply-To: <37977@nixpkgs.nixlore.dev>
References: <37977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37977#issuecomment-376807606
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37977&attempt_id=c94ec41c-ee70-4d06-970b-7017b3312d6d)

The following builds were skipped because they don't evaluate on x86_64-darwin: peek

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
