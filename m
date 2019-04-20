From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Yakuake: fails to launch when installed as user and as part of system configuration
Date: Sat, 20 Apr 2019 19:40:07 +0000
Message-ID: <38455.c485157384@nixpkgs.nixlore.dev>
In-Reply-To: <38455@nixpkgs.nixlore.dev>
References: <38455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38455#issuecomment-485157384
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just encountered a similar problem on (NixOS 19.03, gnome3 desktop) but dbus complaining that it can not find kglobalaccel. This solved the problem:
```
services.dbus.packages = [ pkgs.libsForQt5.kglobalaccel ];
```
