From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing: remote devices lost on reboot
Date: Sat, 22 Jun 2019 18:59:51 +0000
Message-ID: <63662.c504690538@nixpkgs.nixlore.dev>
In-Reply-To: <63662@nixpkgs.nixlore.dev>
References: <63662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63662#issuecomment-504690538
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

try these options, they fixed something similar for me:

```
services.syncthing.declarative.overrideDevices = false;
services.syncthing.declarative.overrideFolders = false;
```
