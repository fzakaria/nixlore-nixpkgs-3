From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs.pyqt5: 5.11.3 -> 5.12
Date: Thu, 06 Jun 2019 01:36:58 +0000
Message-ID: <56354.c499315805@nixpkgs.nixlore.dev>
In-Reply-To: <56354@nixpkgs.nixlore.dev>
References: <56354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56354#issuecomment-499315805
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now I'm getting
> Fatal error: PyQt5.QtQml is required to run qutebrowser but could not be imported! Maybe it's not installed?

This can probably be fixed by adding more options into `pkgs/development/python-modules/pyqt/5.x.nix`. It depends on `qtbase`, but not `qtdeclarative`.
