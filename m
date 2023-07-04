From: "jlbribeiro" <jlbribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanagerapplet doesn't find icons as user package
Date: Tue, 04 Jul 2023 16:39:16 +0000
Message-ID: <32730.c1620523176@nixpkgs.nixlore.dev>
In-Reply-To: <32730@nixpkgs.nixlore.dev>
References: <32730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32730#issuecomment-1620523176
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Thanks for your explanation; I had gotten the impression that referring `${pkgs.some_package}/bin/some_bin` somewhere in a derivation (like a path) would implicitly install said package. (In this case I guess `nm-applet` actually getting executed [without being explicitly installed] "supported" that perception.)

> - Installing it has other downsides (e.g. it will be started twice due to autostart files in the package).

I was afraid of exactly that, but tried it "out of desperation" :P So far, looks _ok_.

Although I just noticed it was actually missing the "disconnected" one (but showing the "connected to WiFi bars"); ~installing `hicolor-icon-theme` installed the missing one~ [edit] seemed to fix it at first, but there's still some icon missing. :shrug:
