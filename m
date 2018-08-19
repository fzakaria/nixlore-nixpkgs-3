From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efl: 1.20.7 -> 1.21.0
Date: Sun, 19 Aug 2018 21:27:52 +0000
Message-ID: <45331.c414157206@nixpkgs.nixlore.dev>
In-Reply-To: <45331@nixpkgs.nixlore.dev>
References: <45331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45331#issuecomment-414157206
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45331&attempt_id=b8c1213b-3efc-4d72-8509-ca5ffeb97c04)

The following builds were skipped because they don't evaluate on x86_64-darwin: enlightenment.enlightenment

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
