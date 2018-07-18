From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: more include fixes
Date: Wed, 18 Jul 2018 21:52:28 +0000
Message-ID: <43760.c406085880@nixpkgs.nixlore.dev>
In-Reply-To: <43760@nixpkgs.nixlore.dev>
References: <43760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43760#issuecomment-406085880
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43760&attempt_id=8e51a2a1-3a24-492d-be7f-0e0ffc6a81da)

The following builds were skipped because they don't evaluate on x86_64-darwin: mesa_drivers

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
