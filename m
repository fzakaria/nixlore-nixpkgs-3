From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox and VLC segfaults related to QT_PLUGIN_PATH
Date: Thu, 02 Jun 2016 19:41:27 +0000
Message-ID: <9732.c223399917@nixpkgs.nixlore.dev>
In-Reply-To: <9732@nixpkgs.nixlore.dev>
References: <9732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9732#issuecomment-223399917
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this again on 16.03. VLC and VirtualBox both segfaulted:

```
kernel: VirtualBox[1661]: segfault at 7f73907df6b0 ip 00007f73907df6b0 sp 00007fffb8d46ae8 error 14
kernel: vlc[2010]: segfault at 7fc9d9b6d6b0 ip 00007fc9d9b6d6b0 sp 00007fc9f4a937c8 error 14 in libXft.so.2.3.2[7fc9d9d74000+15000]
```

Removing `~/.nix-profile` from `QT_PLUGIN_PATH` made it work. However after that the segfaults also disappeared with the normal `QT_PLUGIN_PATH` setting, so I'm not sure what's going on...

The Qt stuff in `~/.nix-profile` comes via the propagatedUserEnvPkgs of LibreOffice BTW. We should probably 1) not propagate stuff in LibreOffice; 2) move ~/.nix-profile to the end of `QT_PLUGIN_PATH` to minimize the risk that stuff installed via `nix-env` will break the system.
