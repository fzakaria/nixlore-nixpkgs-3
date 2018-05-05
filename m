From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eid-mw: 4.1.19 -> 4.4.1
Date: Sat, 05 May 2018 22:00:38 +0000
Message-ID: <40012.c386838097@nixpkgs.nixlore.dev>
In-Reply-To: <40012@nixpkgs.nixlore.dev>
References: <40012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40012#issuecomment-386838097
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40012&attempt_id=3f99b14f-1d3d-40ff-94f6-a8954fba6908)

The following builds were skipped because they don't evaluate on x86_64-darwin: eid-mw

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
