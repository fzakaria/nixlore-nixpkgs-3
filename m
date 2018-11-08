From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsyslog: 8.38.0 -> 8.39.0
Date: Thu, 08 Nov 2018 22:44:03 +0000
Message-ID: <49951.c437183426@nixpkgs.nixlore.dev>
In-Reply-To: <49951@nixpkgs.nixlore.dev>
References: <49951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49951#issuecomment-437183426
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49951&attempt_id=083364be-51a4-4f2d-a9c4-ca6a93ae046e)

The following builds were skipped because they don't evaluate on x86_64-darwin: rsyslog

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
