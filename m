From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 21.0.3 -> 21.1.1
Date: Sat, 31 Mar 2018 07:03:55 +0000
Message-ID: <38187.c377671947@nixpkgs.nixlore.dev>
In-Reply-To: <38187@nixpkgs.nixlore.dev>
References: <38187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38187#issuecomment-377671947
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38187&attempt_id=ef51f782-d64a-4cb2-aebf-894165092b42)

The following builds were skipped because they don't evaluate on x86_64-darwin: obs-studio

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
