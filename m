From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-ndi not working
Date: Thu, 10 Dec 2020 05:48:09 +0000
Message-ID: <82506.c742256680@nixpkgs.nixlore.dev>
In-Reply-To: <82506@nixpkgs.nixlore.dev>
References: <82506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82506#issuecomment-742256680
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into this issue myself, and @yvt's suggested fix worked. I also linked in `locale/en-US.ini` so that the menu labels showed up correctly.

I'm using home-manager, so here's the code I used instead of a manual `ln`:

```
# Managing the OBS-NDI plugin.
#
# Could be extended into an "OBS plugin" set of modules, probably...
home.file.".config/obs-studio/plugins/obs-ndi/bin/64bit/obs-ndi.so".source =
  "${pkgs.obs-ndi}/lib/x86_64-linux-gnu/obs-plugins/obs-ndi.so";
home.file.".config/obs-studio/plugins/obs-ndi/data/locale/en-US.ini".source =
  "${pkgs.obs-ndi}/share/obs/obs-plugins/obs-ndi/locale/en-US.ini";
```
