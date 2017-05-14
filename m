From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No icons in KDE applications running outside Plasma
Date: Sun, 14 May 2017 17:00:19 +0000
Message-ID: <25762.c301325419@nixpkgs.nixlore.dev>
In-Reply-To: <25762@nixpkgs.nixlore.dev>
References: <25762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25762#issuecomment-301325419
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a bug; this is how Qt 5 is supposed to work.

Outside of Plasma, one must manually set the environment variable `QT_QPA_PLATFORMTHEME` environment variable to select a platform theme. Setting `kde` will mimic the Plasma theme. Setting `qt5ct` will allow using the `qt5ct` package to configure the theme.
