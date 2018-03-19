From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Flatpak
Date: Mon, 19 Mar 2018 14:08:08 +0000
Message-ID: <33371.c374224027@nixpkgs.nixlore.dev>
In-Reply-To: <33371@nixpkgs.nixlore.dev>
References: <33371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33371#issuecomment-374224027
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For xdg-desktop-portal, it turns out a service file were not being installed, https://github.com/flatpak/xdg-desktop-portal/pull/159 fixed it.

The `tests.flatpak.x86_64-linux` seem to be failing due to a timeout, see the attached log
[tests.flatpak.log.txt](https://github.com/NixOS/nixpkgs/files/1825143/tests.flatpak.log.txt)


Increasing the timeout to 600 fixed two tests (`Flatpak/test-repo-system.sh.test` and `Flatpak/test-repo.sh.test`).
