From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libu2f-server: 1.0.1 -> 1.1.0
Date: Mon, 07 May 2018 21:01:57 +0000
Message-ID: <40138.c387205412@nixpkgs.nixlore.dev>
In-Reply-To: <40138@nixpkgs.nixlore.dev>
References: <40138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40138#issuecomment-387205412
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40138&attempt_id=44c56be7-ebdd-4a40-9bfb-fb4f6977b613)

The following builds were skipped because they don't evaluate on x86_64-darwin: libu2f-server, pam_u2f

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
