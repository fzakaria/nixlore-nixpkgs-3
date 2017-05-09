From: "onmh" <onmh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm doesn't care about local fr from configuration.nix file
Date: Tue, 09 May 2017 15:05:02 +0000
Message-ID: <20391.c300194065@nixpkgs.nixlore.dev>
In-Reply-To: <20391@nixpkgs.nixlore.dev>
References: <20391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20391#issuecomment-300194065
X-GitHub-Login: onmh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

exactly the same problem with nixos 17.03

configuration.nix relevant settings :

  i18n = {
    consoleFont = "Lat2-Terminus16";
    consoleKeyMap = "fr";
    consoleUseXkbConfig = true;
    defaultLocale = "fr_FR.UTF-8";
  };
...
  services.xserver.enable = true;
  services.xserver.layout = "fr";
  services.xserver.xkbVariant = "latin9";
  services.xserver.xkbOptions = "eurosign:e";
