From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] processing3: update the hash of the reference
Date: Thu, 22 Nov 2018 01:00:51 +0000
Message-ID: <50638.c440873394@nixpkgs.nixlore.dev>
In-Reply-To: <50638@nixpkgs.nixlore.dev>
References: <50638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50638#issuecomment-440873394
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50638&attempt_id=222a438c-d6ab-421f-baad-dc75425684a6)

The following builds were skipped because they don't evaluate on x86_64-linux: processing

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
