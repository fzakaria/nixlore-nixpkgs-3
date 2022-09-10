From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: at-spi2-core has a large closure size
Date: Sat, 10 Sep 2022 13:51:35 +0000
Message-ID: <62421.c1242733670@nixpkgs.nixlore.dev>
In-Reply-To: <62421@nixpkgs.nixlore.dev>
References: <62421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62421#issuecomment-1242733670
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is correct, the [dbus-daemon path is hardcoded](https://gitlab.gnome.org/GNOME/at-spi2-core/-/blob/4ac586ea3f0cac3336bdefbf36d5058124e88a68/bus/at-spi-bus-launcher.c#L338) so the program will not be able to work outside of NixOS. Although I would expect that to not matter since on different system, we would use their own global accessibility match any way.

Also note that the closure size will get worse with the upcoming https://github.com/NixOS/nixpkgs/issues/176156.
