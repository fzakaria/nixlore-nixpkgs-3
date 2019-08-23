From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] at-spi2-core: wrap at-spi-bus-launcher
Date: Fri, 23 Aug 2019 04:17:56 +0000
Message-ID: <67320.c524166259@nixpkgs.nixlore.dev>
In-Reply-To: <67320@nixpkgs.nixlore.dev>
References: <67320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67320#issuecomment-524166259
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this might cause a regression on non-`gnome-session` systems if I read the code correctly in this late hour.

Previously, [`/etc/xdg/autostart/at-spi-dbus-bus.desktop`](https://gitlab.gnome.org/GNOME/at-spi2-core/blob/00bb7be3d6d33cac059597f48526397cf46e448b/bus/at-spi-dbus-bus.desktop.in) would launch `at-spi-bus-launcher` with `--launch-immediately` flag. The launcher would then, in the absence of `gsettings-desktop-schemas` [decide to enable the accessibility](https://gitlab.gnome.org/GNOME/at-spi2-core/blob/00bb7be3d6d33cac059597f48526397cf46e448b/bus/at-spi-bus-launcher.c#L839-844) since it was told to launch immediately.

After this, we will always rely on the setting value (unless the launcher is run manually with `--a11y=1`).
