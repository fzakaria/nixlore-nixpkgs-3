From: "doublevoid" <doublevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam doesn't use KDE cursor
Date: Mon, 04 Mar 2024 20:40:38 +0000
Message-ID: <25444.c1977416787@nixpkgs.nixlore.dev>
In-Reply-To: <25444@nixpkgs.nixlore.dev>
References: <25444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25444#issuecomment-1977416787
X-GitHub-Login: doublevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breeze cursor _does not_ work fine on my end. I'm on Plasma 6 on the unstable channel.
![image](https://github.com/NixOS/nixpkgs/assets/28327839/61020ba9-c9b3-4e44-9fe3-29af86c6ad82)
Adding an override to the steam package fixes the cursor.
```nix
  programs.steam.package = pkgs.steam.override {
    extraPkgs = p: [
      p.kdePackages.breeze
    ];
  };
```
