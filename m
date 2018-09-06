From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss_pam_ldapd: 0.9.7 -> 0.9.10
Date: Thu, 06 Sep 2018 23:06:29 +0000
Message-ID: <46226.c419269778@nixpkgs.nixlore.dev>
In-Reply-To: <46226@nixpkgs.nixlore.dev>
References: <46226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46226#issuecomment-419269778
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46226&attempt_id=3b8836b3-874c-434f-a75f-5a2a81341df6)

The following builds were skipped because they don't evaluate on x86_64-darwin: nss_pam_ldapd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
