From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] murmur: mention mumble in description
Date: Mon, 08 Oct 2018 10:09:58 +0000
Message-ID: <48039.c427781951@nixpkgs.nixlore.dev>
In-Reply-To: <48039@nixpkgs.nixlore.dev>
References: <48039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48039#issuecomment-427781951
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48039&attempt_id=59c60920-71ab-4593-883f-f710fcfe2b4d)

The following builds were skipped because they don't evaluate on x86_64-darwin: murmur

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
