From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gqrx: 2.11.1 -> 2.11.2
Date: Sat, 31 Mar 2018 16:37:44 +0000
Message-ID: <38236.c377705805@nixpkgs.nixlore.dev>
In-Reply-To: <38236@nixpkgs.nixlore.dev>
References: <38236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38236#issuecomment-377705805
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38236&attempt_id=8a946071-98ce-4fc5-9a90-85d541b9eafa)

The following builds were skipped because they don't evaluate on x86_64-darwin: gqrx

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
