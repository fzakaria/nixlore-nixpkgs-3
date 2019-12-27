From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma Wayland
Date: Fri, 27 Dec 2019 03:57:59 +0000
Message-ID: <43757.c569180956@nixpkgs.nixlore.dev>
In-Reply-To: <43757@nixpkgs.nixlore.dev>
References: <43757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43757#issuecomment-569180956
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting:
```
qt.qpa.plugin: Could not load the Qt platform plugin "wayland-org.kde.kwin.qpa" in "" even though it was found.
```

when trying to run manually with:
```
dbus-run-session /nix/store/...plasma-workspace.../bin/startplasmacompositor
```

I got the SDDM session file to load by simply adding `pkgs.plasma-workspace` to `services.xserver.displayManager.extraSessionFilePackages`, but it doesn't work. Most likely with the same error as found above, though can't confirm since there are no journal messages.
