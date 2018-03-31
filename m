From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doit: 0.31.0 -> 0.31.1
Date: Sat, 31 Mar 2018 19:52:47 +0000
Message-ID: <38247.c377718810@nixpkgs.nixlore.dev>
In-Reply-To: <38247@nixpkgs.nixlore.dev>
References: <38247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38247#issuecomment-377718810
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38247&attempt_id=69d08f26-5bbd-4767-a1ea-193578e0c61f)

The following builds were skipped because they don't evaluate on x86_64-darwin: doit

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
