From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webtorrent-desktop: fix .desktop Path entries
Date: Wed, 22 Aug 2018 21:26:33 +0000
Message-ID: <45477.c415186256@nixpkgs.nixlore.dev>
In-Reply-To: <45477@nixpkgs.nixlore.dev>
References: <45477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45477#issuecomment-415186256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45477&attempt_id=02cdae43-35dc-4b1b-b2f9-8c60bf3c33d4)

The following builds were skipped because they don't evaluate on aarch64-linux: webtorrent_desktop

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
