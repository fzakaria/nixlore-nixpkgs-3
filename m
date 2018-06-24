From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autokey: init at 0.94.1
Date: Sun, 24 Jun 2018 22:22:30 +0000
Message-ID: <42355.c399792228@nixpkgs.nixlore.dev>
In-Reply-To: <42355@nixpkgs.nixlore.dev>
References: <42355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42355#issuecomment-399792228
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42355&attempt_id=17b6aec8-dc2b-4256-ae27-e3a17579a3aa)

The following builds were skipped because they don't evaluate on x86_64-darwin: autokey

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
