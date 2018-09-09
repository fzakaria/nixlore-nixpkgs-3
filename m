From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NewtonsoftJson: only build Newtonsoft.Json.csproj
Date: Sun, 09 Sep 2018 18:10:35 +0000
Message-ID: <46425.c419734019@nixpkgs.nixlore.dev>
In-Reply-To: <46425@nixpkgs.nixlore.dev>
References: <46425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46425#issuecomment-419734019
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46425&attempt_id=69354704-47c4-4bc7-b8ef-e952cac55a30)

The following builds were skipped because they don't evaluate on aarch64-linux: openra, gdata-sharp, dotnetPackages.Paket, dotnetPackages.FSharpAutoComplete

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
