From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xf86_input_wacom: 0.35.0 -> 0.36.0
Date: Wed, 21 Mar 2018 22:38:35 +0000
Message-ID: <37567.c375119011@nixpkgs.nixlore.dev>
In-Reply-To: <37567@nixpkgs.nixlore.dev>
References: <37567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37567#issuecomment-375119011
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37567&attempt_id=510a2c62-9a5c-4237-99c6-b31eb0c68cfe)

The following builds were skipped because they don't evaluate on x86_64-darwin: xf86_input_wacom

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
