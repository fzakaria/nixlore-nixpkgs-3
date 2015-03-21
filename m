From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Difficulties installing kdeApps_latest or kdeApps_stable
Date: Sat, 21 Mar 2015 17:27:20 +0000
Message-ID: <6899.c84403002@nixpkgs.nixlore.dev>
In-Reply-To: <6899@nixpkgs.nixlore.dev>
References: <6899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6899#issuecomment-84403002
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to add: this will install _all_ of the packages in `kdeApps_stable`! This is probably not what you want. You can pick and choose which apps to install by adding them to your list explicitly, e.g.

```
environment.systemPackages = with pkgs; [
    firefox
    chromium
    mendeley
    spotify
    vlc
    openttd
    kdeApps_stable.okular
  ];
```
