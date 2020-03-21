From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.pandas: parallelize build
Date: Sat, 21 Mar 2020 11:55:19 +0000
Message-ID: <83004.c602033779@nixpkgs.nixlore.dev>
In-Reply-To: <83004@nixpkgs.nixlore.dev>
References: <83004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83004#issuecomment-602033779
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `setupPyBuildFlags` is a `buildPhase` parameter in `buildPythonPackage` when `format="setuptools"`, the default. It will be passed when building the wheel.

Yes, but I don't think that explains where the shell is expanding the environment variable. As far as I see it is passed through
https://github.com/NixOS/nixpkgs/blob/bfb747aacf5bccf1609170839d63e519cf63ca0c/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh#L15
and then exec'd in
https://github.com/NixOS/nixpkgs/blob/bfb747aacf5bccf1609170839d63e519cf63ca0c/pkgs/development/interpreters/python/run_setup.py#L8
and I don't really understand where it is evaluated by a shell (i.e. why this is not setting the argument to the literal `$NIX_BUILD_CORES`).
