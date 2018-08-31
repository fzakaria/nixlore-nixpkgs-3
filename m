From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blastem: init at 0.5.1
Date: Fri, 31 Aug 2018 04:14:14 +0000
Message-ID: <44956.c417547417@nixpkgs.nixlore.dev>
In-Reply-To: <44956@nixpkgs.nixlore.dev>
References: <44956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44956#issuecomment-417547417
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44956&attempt_id=03eaa5e4-a006-4ab5-baef-ee94484cc59a)

The following builds were skipped because they don't evaluate on x86_64-darwin: blastem

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
