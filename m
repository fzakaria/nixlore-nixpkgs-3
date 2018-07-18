From: "tenten8401" <tenten8401@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lutris: init at 0.4.18
Date: Wed, 18 Jul 2018 02:47:00 +0000
Message-ID: <42075.c405791481@nixpkgs.nixlore.dev>
In-Reply-To: <42075@nixpkgs.nixlore.dev>
References: <42075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42075#issuecomment-405791481
X-GitHub-Login: tenten8401
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After messing around with wine some, I realized what may be the issue with the taskset/cpuset invalid problem.

Turns out, the default Wine package in NixOS requires an override for 64-bit application support. This may be the actual problem with the game I was trying to install, which would explain the invalid platform issues.
https://nixos.wiki/wiki/Wine
```
{
  environment.systemPackages = with pkgs; [
      #...
      (wine.override { wineBuild = "wineWow"; })

      # use the following variant to get a 64bit only wine
      #(wine.override { wineBuild = "wine64"; })
      # wineStaging also accepts the wineBuild argument
      #(wineStaging.override { wineBuild = "wineWow"; })
      #...
  ];
}
```
