From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_u2f: 1.0.4 -> 1.0.5
Date: Fri, 20 Apr 2018 09:01:20 +0000
Message-ID: <39209.c383033535@nixpkgs.nixlore.dev>
In-Reply-To: <39209@nixpkgs.nixlore.dev>
References: <39209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39209#issuecomment-383033535
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39209&attempt_id=8ef0255c-3803-4e9a-bc76-b2f9d82c9a69)

The following builds were skipped because they don't evaluate on x86_64-darwin: pam_u2f

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
