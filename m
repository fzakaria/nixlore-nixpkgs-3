From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texmacs: 1.99.11 -> 1.99.13
Date: Thu, 02 Jul 2020 22:48:57 +0000
Message-ID: <84816.r442058513@nixpkgs.nixlore.dev>
In-Reply-To: <84816@nixpkgs.nixlore.dev>
References: <84816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84816#pullrequestreview-442058513
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that after adding `qt5.qtwayland` to `environment.systemPackages` (followed by `nixos-rebuild switch`),
```bash
nix-shell -I nixpkgs=. -p texmacs --run 'QT_QPA_PLATFORM=wayland texmacs'
```
in a repo with 49f14e49ebbe42699ba9393aa68e7aea73fae6fa checked out does work and launches a texmacs window. :rocket:

Interestingly, despite setting `QT_QPA_PLATFORM`, the following warning is still emitted:
```
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
```

(Without the `QT_QPA_PLATFORM=wayland`, I'd still get the error messages `qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""` and `Aborted                 (Speicherabzug geschrieben)` additionally to the warning, and no texmacs window would appear.)

The toolbar icons and the UI in general seem much larger than they were with texmacs 1.99.11:
![Bildschirmfoto von 2020-07-03 00-46-32](https://user-images.githubusercontent.com/97746/86415256-bdad0200-bcc6-11ea-81ab-0eec4964e1a3.png)
