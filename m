From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-cash: 2.9.4 -> 3.0
Date: Thu, 14 Dec 2017 21:35:15 +0000
Message-ID: <32642.c351842828@nixpkgs.nixlore.dev>
In-Reply-To: <32642@nixpkgs.nixlore.dev>
References: <32642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32642#issuecomment-351842828
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you have insights on correct usage of QT_PLUGIN_* variables?

They should not be set. They will be set correctly when installed on NixOS or with `nix-env`. (This means, unfortunately, that Qt applications do not work with `nix-build` or `nix-shell`.) If set at build-time, the application tends to integrate poorly with non-KDE and non-NixOS systems.
