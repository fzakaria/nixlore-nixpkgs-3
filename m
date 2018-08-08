From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rt: 4.4.2 -> 4.4.3
Date: Wed, 08 Aug 2018 08:25:41 +0000
Message-ID: <44685.c411328192@nixpkgs.nixlore.dev>
In-Reply-To: <44685@nixpkgs.nixlore.dev>
References: <44685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44685#issuecomment-411328192
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44685&attempt_id=d8bfcb50-d179-4391-92f9-bd11168c8882)

The following builds were skipped because they don't evaluate on x86_64-darwin: rt

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
