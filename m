From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: 2.2.2 -> 2.3.0
Date: Tue, 09 Oct 2018 09:06:39 +0000
Message-ID: <47827.c428117843@nixpkgs.nixlore.dev>
In-Reply-To: <47827@nixpkgs.nixlore.dev>
References: <47827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47827#issuecomment-428117843
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47827&attempt_id=446a7d5f-d918-4cdd-8265-cf6b03a194a7)

The following builds were skipped because they don't evaluate on x86_64-darwin: audacity

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
