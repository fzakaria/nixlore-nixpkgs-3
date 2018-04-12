From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dashing: init at 2018-02-15
Date: Thu, 12 Apr 2018 08:44:19 +0000
Message-ID: <38813.c380725925@nixpkgs.nixlore.dev>
In-Reply-To: <38813@nixpkgs.nixlore.dev>
References: <38813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38813#issuecomment-380725925
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38813&attempt_id=f9b85ec1-427a-46c1-8f3b-08c6bf033065)

The following builds were skipped because they don't evaluate on x86_64-darwin: dashing

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
