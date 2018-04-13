From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simgear: 2017.3.1 -> 2018.1.1
Date: Fri, 13 Apr 2018 06:49:25 +0000
Message-ID: <38891.c381040923@nixpkgs.nixlore.dev>
In-Reply-To: <38891@nixpkgs.nixlore.dev>
References: <38891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38891#issuecomment-381040923
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38891&attempt_id=560afd0b-47a4-4ff5-a2f8-142122a73601)

The following builds were skipped because they don't evaluate on x86_64-darwin: simgear

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
