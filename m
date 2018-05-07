From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 3.22.1 -> 3.23.0
Date: Mon, 07 May 2018 12:48:40 +0000
Message-ID: <40119.c387053831@nixpkgs.nixlore.dev>
In-Reply-To: <40119@nixpkgs.nixlore.dev>
References: <40119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40119#issuecomment-387053831
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40119&attempt_id=a7217984-64b2-4f50-aaf8-ddf514aa2af8)

The following builds were skipped because they don't evaluate on x86_64-darwin: calibre

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
