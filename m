From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs.dm-sonnet: 1.30 -> 1.33
Date: Wed, 26 Jun 2019 18:24:17 +0000
Message-ID: <63809.c505991078@nixpkgs.nixlore.dev>
In-Reply-To: <63809@nixpkgs.nixlore.dev>
References: <63809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63809#issuecomment-505991078
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I fixed the "no dist-info" problem. I unpacked the built wheel and noticed that the package is called `tensorflow-probability` (maybe picked up from `pname` somehow?) while the dist-info dir is called `tfp-nightly` because the setup.py wasn't [told](https://github.com/tensorflow/probability/blob/master/setup.py#L37) that it is a release.

Unfortunately to fix it I had to patch the setup.py, because as far as I can see there is no way to pass flags to `pip install` using `buildPythonPackage`. Is that right?

The attempt to install `tensorflow` was fixed by changing the dash in `pname` to an underscore. Not sure why, or what the canonical name is (I sometimes see dash, sometimes underscore with pip packages).
