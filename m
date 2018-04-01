From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seafile-client: 6.1.6 -> 6.1.7
Date: Sun, 01 Apr 2018 16:42:21 +0000
Message-ID: <38282.c377799430@nixpkgs.nixlore.dev>
In-Reply-To: <38282@nixpkgs.nixlore.dev>
References: <38282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38282#issuecomment-377799430
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38282&attempt_id=c9c17446-58d4-4b47-a317-42882fb47411)

The following builds were skipped because they don't evaluate on x86_64-darwin: seafile-client

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
