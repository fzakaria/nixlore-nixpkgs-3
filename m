From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: 2.4.0 -> 2.5.0
Date: Thu, 12 Apr 2018 21:32:57 +0000
Message-ID: <38873.c380951088@nixpkgs.nixlore.dev>
In-Reply-To: <38873@nixpkgs.nixlore.dev>
References: <38873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38873#issuecomment-380951088
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38873&attempt_id=9f513980-148c-4f84-b3b7-aeee4a4c0de1)

The following builds were skipped because they don't evaluate on x86_64-darwin: radare2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
