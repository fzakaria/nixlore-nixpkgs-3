From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: 2.16.1 -> 2.16.4
Date: Mon, 19 Nov 2018 11:41:18 +0000
Message-ID: <50711.c439865252@nixpkgs.nixlore.dev>
In-Reply-To: <50711@nixpkgs.nixlore.dev>
References: <50711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50711#issuecomment-439865252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50711&attempt_id=07126fe8-9f83-4a14-9dda-3df3878d16e0)

The following builds were skipped because they don't evaluate on aarch64-linux: librealsense

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
