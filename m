From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 22.0.2 -> 22.0.3
Date: Tue, 09 Oct 2018 09:20:03 +0000
Message-ID: <47756.c428121882@nixpkgs.nixlore.dev>
In-Reply-To: <47756@nixpkgs.nixlore.dev>
References: <47756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47756#issuecomment-428121882
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47756&attempt_id=1f9d4cf5-d4a3-4f22-9a69-f07bc8852c8a)

The following builds were skipped because they don't evaluate on x86_64-darwin: obs-studio

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
