From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minishift: 1.25.0 -> 1.26.1
Date: Thu, 01 Nov 2018 23:27:00 +0000
Message-ID: <49610.c435220481@nixpkgs.nixlore.dev>
In-Reply-To: <49610@nixpkgs.nixlore.dev>
References: <49610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49610#issuecomment-435220481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49610&attempt_id=ded76efa-1599-42d7-a6a5-6aaa99f142d5)

The following builds were skipped because they don't evaluate on x86_64-darwin: minishift

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
