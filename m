From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbguard: 0.7.2 -> 0.7.4
Date: Fri, 13 Jul 2018 02:09:28 +0000
Message-ID: <43454.c404704050@nixpkgs.nixlore.dev>
In-Reply-To: <43454@nixpkgs.nixlore.dev>
References: <43454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43454#issuecomment-404704050
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43454&attempt_id=58ba2134-9117-450a-8184-015b3c24e625)

The following builds were skipped because they don't evaluate on x86_64-darwin: usbguard

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
