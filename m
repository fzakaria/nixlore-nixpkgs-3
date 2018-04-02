From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 21.0.0 -> 22.0.0
Date: Mon, 02 Apr 2018 17:04:15 +0000
Message-ID: <38346.c377979742@nixpkgs.nixlore.dev>
In-Reply-To: <38346@nixpkgs.nixlore.dev>
References: <38346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38346#issuecomment-377979742
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38346&attempt_id=92b45018-1c7b-4926-966a-a04a30b0bf24)

The following builds were skipped because they don't evaluate on x86_64-darwin: mkvtoolnix

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
