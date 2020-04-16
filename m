From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix: ulauncher paths finding
Date: Thu, 16 Apr 2020 05:18:52 +0000
Message-ID: <85350.c614421246@nixpkgs.nixlore.dev>
In-Reply-To: <85350@nixpkgs.nixlore.dev>
References: <85350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85350#issuecomment-614421246
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@WithoutCaps Are you using ulauncher installed in systemPackages?
Please also read my commit message
```
We construct the ulauncher data path from xdg_data_dirs
and prevent it from being a nix store path or being xdg_data_home.
We do this to prevent /nix/store paths being hardcoded to shortcuts.json.
On NixOS this path will either be /run/current-system/sw/share/ulauncher
or $HOME/.nix-profile/share/ulauncher if the user used nix-env.
```

What we could do is have it fallback to code that would return paths from `/nix/store`.
It'll be broken and hardcoded on non-nixos linux, but you won't get an exception. And you won't get an exception if it isn't installed.
