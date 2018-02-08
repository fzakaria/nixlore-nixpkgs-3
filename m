From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: Add QT_QPA_PLATFORM_PLUGIN_PATH
Date: Thu, 08 Feb 2018 15:29:08 +0000
Message-ID: <33146.c364147289@nixpkgs.nixlore.dev>
In-Reply-To: <33146@nixpkgs.nixlore.dev>
References: <33146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33146#issuecomment-364147289
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried adding this to my `configuration.nix`: 

```
environment.variables.QT_QPA_PLATFORM_PLUGIN_PATH = 
    "${pkgs.qt5.qtbase.bin}/lib/qt-${pkgs.qt5.qtbase.qtCompatVersion}/plugins/platforms";
```


However, `electrum` still complaints about not being able to find the necessary plugin. Presumably because I'm running NixOS 17.09, whose `pkgs.qt5` is a different version from the one in `nixpkgs` unstable where I'm getting `electrum` from (which makes total sense, but also means that this QT program still doesn't run unless I override `QT_QPA_PLATFORM_PLUGIN_PATH` locally as originally suggested in this pull-request 😢).
