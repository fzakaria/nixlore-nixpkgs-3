From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-user-share: 1.20.0 -> 1.20.1
Date: Wed, 04 Jul 2018 04:57:13 +0000
Message-ID: <42981.c402363080@nixpkgs.nixlore.dev>
In-Reply-To: <42981@nixpkgs.nixlore.dev>
References: <42981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42981#issuecomment-402363080
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42981&attempt_id=5478e64b-3661-4c29-a976-97377a3f108b)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-user-share

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
