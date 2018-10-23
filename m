From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgnurl: 7.54.1 -> 7.61.1.
Date: Tue, 23 Oct 2018 20:20:02 +0000
Message-ID: <48792.c432403977@nixpkgs.nixlore.dev>
In-Reply-To: <48792@nixpkgs.nixlore.dev>
References: <48792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48792#issuecomment-432403977
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48792&attempt_id=0f97b387-b6ff-4292-af32-690cb9bf2c52)

The following builds were skipped because they don't evaluate on x86_64-darwin: gnunet

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
