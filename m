From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser segfaults under Qt 5.5
Date: Mon, 18 Jul 2016 05:32:30 +0000
Message-ID: <17052.c233231170@nixpkgs.nixlore.dev>
In-Reply-To: <17052@nixpkgs.nixlore.dev>
References: <17052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17052#issuecomment-233231170
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, PyQt needs to be the same version as Qt as far as I know.  However updating PyQt should be as easy as updating the version in `pyqt/5.x.nix` and then referencing the correct Qt version in `python-packages.nix`.  We also only have three packages depending on PyQt (qutebrowser, calibre, and openshot-qt), so it should be straightforward to test.
