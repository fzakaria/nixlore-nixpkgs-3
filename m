From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngrok: enable darwin build
Date: Mon, 02 Apr 2018 18:10:38 +0000
Message-ID: <38337.c377997761@nixpkgs.nixlore.dev>
In-Reply-To: <38337@nixpkgs.nixlore.dev>
References: <38337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38337#issuecomment-377997761
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38337&attempt_id=b3b41eda-2a8f-4afc-96b9-30a68b83242f)

The following builds were skipped because they don't evaluate on x86_64-darwin: ngrok

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
