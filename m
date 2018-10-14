From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] react-native-debugger: 0.7.20 -> 0.8.1
Date: Sun, 14 Oct 2018 02:29:20 +0000
Message-ID: <48366.c429591074@nixpkgs.nixlore.dev>
In-Reply-To: <48366@nixpkgs.nixlore.dev>
References: <48366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48366#issuecomment-429591074
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48366&attempt_id=865ecb2b-64ff-4415-ae76-43a9145ebb4f)

The following builds were skipped because they don't evaluate on x86_64-darwin: react-native-debugger

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
