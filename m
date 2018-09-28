From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelp: 1.2.17 -> 1.2.18
Date: Fri, 28 Sep 2018 20:37:22 +0000
Message-ID: <47014.c425558766@nixpkgs.nixlore.dev>
In-Reply-To: <47014@nixpkgs.nixlore.dev>
References: <47014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47014#issuecomment-425558766
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47014&attempt_id=5c6d4328-d308-46c8-80e4-25c0f2efe496)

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
