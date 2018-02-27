From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] init: Pebble sdk at 4.5
Date: Tue, 27 Feb 2018 01:08:13 +0000
Message-ID: <35083.c368709906@nixpkgs.nixlore.dev>
In-Reply-To: <35083@nixpkgs.nixlore.dev>
References: <35083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35083#issuecomment-368709906
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Better fetch from GitHub and, if you like, raise an upstream issue about including tests on PyPI.
- I think you should add `libpebble2` to the python package set (using `callPackage` from `python-packages.nix`). You can then override the progressbar2 version like so: https://github.com/peterhoeg/nixpkgs/blob/master/pkgs/servers/home-assistant/default.nix#L8 and create a `pypkjs.nix` file which you call just like `frontend.nix` in the example.
