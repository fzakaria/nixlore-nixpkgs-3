From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-progs: 4.17.1 -> 4.19
Date: Sat, 10 Nov 2018 14:27:00 +0000
Message-ID: <50175.c437587577@nixpkgs.nixlore.dev>
In-Reply-To: <50175@nixpkgs.nixlore.dev>
References: <50175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50175#issuecomment-437587577
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50175&attempt_id=f2ad977e-55b1-4078-bc38-41bf647a1f8f)

The following builds were skipped because they don't evaluate on x86_64-darwin: btrfs-progs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
