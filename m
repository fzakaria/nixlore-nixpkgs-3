From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: 4.4.0.r1 -> 5.6.1
Date: Wed, 04 Mar 2020 02:00:37 +0000
Message-ID: <81207.c594277009@nixpkgs.nixlore.dev>
In-Reply-To: <81207@nixpkgs.nixlore.dev>
References: <81207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81207#issuecomment-594277009
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On that note, I've discovered a nixos specific bug :grin:

I noticed this error while running the app:
```
2020-03-03 20:56:12,039 | WARNING | ulauncher.utils.image_loader: load_image() | Could not load image /nix/store/91givlax93csd9l1k0i2ffszmdxdy25l-ulauncher-4.3.2.r8/share/ulauncher/media/stackoverflow-icon.svg. E: g-file-error-quark: Failed to open file “/nix/store/91givlax93csd9l1k0i2ffszmdxdy25l-ulauncher-4.3.2.r8/share/ulauncher/media/stackoverflow-icon.svg”: No such file or directory (4)
```

this lead me to believe some sort of config file has hardcoded paths to the old output.

From looking at `.config/ulanucher/shortcuts.json` this was true:
* https://gist.github.com/worldofpeace/fa64a077c1c7a69f2fdd69dd946676f4
