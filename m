From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bulwark: 1.14.2 -> 1.25.2, nixos/bulwark: update & improve module, add themes support, bulwark-plugins: add missing plugins from extension store, update
Date: Fri, 25 Dec 2026 20:49:35 +0000
Message-ID: <574920.c8076115584@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920#issuecomment-8076115584
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225204935.Iarm3wGgHg9y4RQjmlXTLVkfLowOPegRNR0ikHH_Ju8@z>

> As a rule of thumb unmaintained upstream packages are dropped with an alias that explains the reason for dropping, I believe the same principle can be applied here.

I tried to add it to the `mapAliases` in `aliases.nix` like this

```nix
bulwark-plugins.openpgp = throw "'bulwark-plugins-openpgp' has been removed as it has been archived upstream.";
```

but I get told that `bulwark-plugins` is still in `all-packages.nix`.
