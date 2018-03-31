From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightstep-tracer-cpp: mark as broken
Date: Sat, 31 Mar 2018 18:33:24 +0000
Message-ID: <38242.c377713729@nixpkgs.nixlore.dev>
In-Reply-To: <38242@nixpkgs.nixlore.dev>
References: <38242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38242#issuecomment-377713729
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38242&attempt_id=4792ef68-6dfb-45eb-90e3-eb235e7a2351)

The following builds were skipped because they don't evaluate on aarch64-linux: lightstep-tracer-cpp

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
