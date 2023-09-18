From: "Luz" <Luz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt applications fail due to xcb plugin mismatch
Date: Mon, 18 Sep 2023 18:22:02 +0000
Message-ID: <24256.c1724145403@nixpkgs.nixlore.dev>
In-Reply-To: <24256@nixpkgs.nixlore.dev>
References: <24256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24256#issuecomment-1724145403
X-GitHub-Login: Luz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not found my desired solution in this thread, but in [that other one](https://discourse.nixos.org/t/how-can-i-build-a-python-package-that-uses-qt/7657). So I'd like to link it to here, in case anyone else is stumbling upon this.
I suggest to add the following line to the nix-shell file (in my case to a `default.nix`):
`QT_QPA_PLATFORM_PLUGIN_PATH="${qt5.qtbase.bin}/lib/qt-${qt5.qtbase.version}/plugins";`
