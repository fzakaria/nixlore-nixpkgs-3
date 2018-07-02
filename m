From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zoom black video on NixOS
Date: Mon, 02 Jul 2018 22:16:47 +0000
Message-ID: <41203.c401954559@nixpkgs.nixlore.dev>
In-Reply-To: <41203@nixpkgs.nixlore.dev>
References: <41203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41203#issuecomment-401954559
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Flatpak-packaged version of Zoom works correctly.

To test, add `services.flatpak.enable = true;` to your configuration and run:
```
flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
flatpak update
flatpak install flathub us.zoom.Zoom
flatpak run us.zoom.Zoom
```

I'm attempting to determine what the difference is, but it appears this is not a system issue. So far, I've found that the Flatpak package is running the `ZoomLauncher` binary, which doesn't work on NixOS by default as it resets `LD_LIBRARY_PATH`. However, it appears this binary isn't doing much other than forking the `zoom` process.
