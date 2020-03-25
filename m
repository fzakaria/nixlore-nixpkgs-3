From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qgis: 3.10.1 -> 3.10.4 (+ libs)
Date: Wed, 25 Mar 2020 02:07:13 +0000
Message-ID: <83317.c603599447@nixpkgs.nixlore.dev>
In-Reply-To: <83317@nixpkgs.nixlore.dev>
References: <83317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83317#issuecomment-603599447
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> thinking I wonder whether `proj: 6.1.1 -> 6.3.1` (currently [cbb385a](https://github.com/NixOS/nixpkgs/commit/cbb385a052cdf58f3f78707da4b4241f2bec3753)) and `pythonPackages.pyproj: 2.2.2 -> 2.6.0` (currently [da164cb](https://github.com/NixOS/nixpkgs/commit/da164cbba59882a2deb41cbf278b9b88ded55f9e)) should instead be done in a **single** commit, as one AFAIK cannot bump one without breaking the other.

I would have them as separate commits, as it might help to bisect if the bump in pyproj or proj caused a regression
