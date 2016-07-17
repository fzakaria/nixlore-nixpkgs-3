From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.pyqt5 is broken on master
Date: Sun, 17 Jul 2016 18:04:51 +0000
Message-ID: <17045.c233195106@nixpkgs.nixlore.dev>
In-Reply-To: <17045@nixpkgs.nixlore.dev>
References: <17045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17045#issuecomment-233195106
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The qmake binary the builder detects, `/nix/store/517s8rgjl7yda8s3kfzlxnp0zapsix13-qtbase-5.5.1-dev/bin/qmake`, is not the correct one. `pyqt5` should depend on `qmakeHook`, this is probably the cause of the error.
