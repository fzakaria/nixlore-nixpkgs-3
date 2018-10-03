From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nauty: 26r10 -> 26r11
Date: Wed, 03 Oct 2018 13:06:53 +0000
Message-ID: <47754.c426630479@nixpkgs.nixlore.dev>
In-Reply-To: <47754@nixpkgs.nixlore.dev>
References: <47754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47754#issuecomment-426630479
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47754&attempt_id=f9a0fa64-3ba5-4329-a3c8-bc54caf72718)

The following builds were skipped because they don't evaluate on x86_64-darwin: nauty

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
