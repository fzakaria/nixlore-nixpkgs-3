From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eid-mw: 4.4.2 -> 4.4.3
Date: Thu, 28 Jun 2018 06:09:49 +0000
Message-ID: <42711.c400922049@nixpkgs.nixlore.dev>
In-Reply-To: <42711@nixpkgs.nixlore.dev>
References: <42711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42711#issuecomment-400922049
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42711&attempt_id=b4a38ed8-5e82-4cdc-b35a-49e0b575b336)

The following builds were skipped because they don't evaluate on x86_64-darwin: eid-mw

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
