From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helmfile: update from 0.19.0 to 0.40.1
Date: Tue, 09 Oct 2018 22:29:45 +0000
Message-ID: <48100.c428375239@nixpkgs.nixlore.dev>
In-Reply-To: <48100@nixpkgs.nixlore.dev>
References: <48100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48100#issuecomment-428375239
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48100&attempt_id=180a62ba-80e1-47f6-8fb8-09aad905a801)

The following builds were skipped because they don't evaluate on aarch64-linux: helmfile

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
