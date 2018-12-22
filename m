From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdr: revisited version of https://github.com/NixOS/nixpkgs/pull/32050
Date: Sat, 22 Dec 2018 20:18:08 +0000
Message-ID: <52686.c449595342@nixpkgs.nixlore.dev>
In-Reply-To: <52686@nixpkgs.nixlore.dev>
References: <52686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52686#issuecomment-449595342
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, I expect following error (should be visible in journal):
```
vdr: error while reading '/var/lib/vdr/sources.conf'
vdr: error while reading '/var/lib/vdr/channels.conf'
vdr: no primary device found - using first device!
```
A good default for sources.conf can be found in ${pkgs.vdr}/share/vdr/conf or http://www.vdr-wiki.de/wiki/index.php/Sources.conf .
Channels.conf depends on the DVB  source you want to use. If you have german DVB-S, you can use the channels.conf which is in the same folder as the sources.conf or you can start creating our own. I can recommend following page http://vdr-wiki.de/wiki/index.php/Channels.conf .

But the main issue is not having a DVB device. It seems that vdr doesn't start if no DVB device is available.
