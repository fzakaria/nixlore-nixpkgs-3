From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.glom: init at 18.3.1
Date: Tue, 04 Dec 2018 12:01:58 +0000
Message-ID: <51179.c444076422@nixpkgs.nixlore.dev>
In-Reply-To: <51179@nixpkgs.nixlore.dev>
References: <51179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51179#issuecomment-444076422
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is that wise? Packages that rely on the PyPI version won't be able to use it as a dependency…

This happens for relatively many packages. During the `setup.py install` phase the `version` field in `setup.py` of all packages in `$PYTHONPATH` will be parsed and checked if they're compatible.

Or am I misunderstanding your concern?
