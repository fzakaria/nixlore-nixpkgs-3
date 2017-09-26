From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager depends on GNOME wallpapers
Date: Tue, 26 Sep 2017 11:11:11 +0000
Message-ID: <29766.c332165583@nixpkgs.nixlore.dev>
In-Reply-To: <29766@nixpkgs.nixlore.dev>
References: <29766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29766#issuecomment-332165583
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gnome-backgrounds` are a dependency of `gsettings-desktop-schemas`. The schemas need path to backgrounds so they could set a default background.

I agree that `withGnome` should be `false` by default and `pkgs/desktops/gnome-3/default.nix` should override it.
