From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unshield: 1.4.2 -> 1.4.3
Date: Thu, 08 Nov 2018 20:53:02 +0000
Message-ID: <49941.c437151639@nixpkgs.nixlore.dev>
In-Reply-To: <49941@nixpkgs.nixlore.dev>
References: <49941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49941#issuecomment-437151639
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49941&attempt_id=311b9071-7776-4ab7-a19a-b50efa780292)

The following builds were skipped because they don't evaluate on x86_64-darwin: unshield

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
