From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] add various elementary thirdparty applications
Date: Fri, 14 Sep 2018 00:07:03 +0000
Message-ID: <46365.c421189917@nixpkgs.nixlore.dev>
In-Reply-To: <46365@nixpkgs.nixlore.dev>
References: <46365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46365#issuecomment-421189917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46365&attempt_id=980179d5-1161-40fb-a52b-54a3a0d3a8b2)

The following builds were skipped because they don't evaluate on x86_64-darwin: bookworm, quilter, notejot, taxi, meteo, hashit, vocal, aesop

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
