From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notion-app: (linux) init at 7.49.0
Date: Wed, 23 Dec 2026 15:18:27 +0000
Message-ID: <606056.c7997930928@nixpkgs.nixlore.dev>
In-Reply-To: <606056@nixpkgs.nixlore.dev>
References: <606056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606056#issuecomment-7997930928
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223151827.D6xkLI-AMzQro_KOh6eevwEHCm9rtDh3abLCwVwtkTI@z>

@xiaoxiangmoe please review now, I think this pattern with `supportedFeatures = [ "commit" ]` works to keep the update script maintainable per architecture.

I tested the update script on linux like so:

```
nix-shell maintainers/scripts/update.nix --argstr package notion-app --argstr skip-prompt true --arg commit true
```

and it produced identical output as https://github.com/NixOS/nixpkgs/pull/597215, with a new commit `notion-app: (darwin) 7.42.3 -> 7.48.0`.
