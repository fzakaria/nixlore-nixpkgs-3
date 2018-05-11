From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerdns: 4.1.1 -> 4.1.2
Date: Fri, 11 May 2018 08:58:59 +0000
Message-ID: <40328.c388305244@nixpkgs.nixlore.dev>
In-Reply-To: <40328@nixpkgs.nixlore.dev>
References: <40328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40328#issuecomment-388305244
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40328&attempt_id=89058fc3-87d1-4f9f-85a0-e24fc45bd241)

The following builds were skipped because they don't evaluate on x86_64-darwin: powerdns

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
