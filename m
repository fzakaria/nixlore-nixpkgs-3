From: "mbakke" <mbakke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update ds4drv and dependencies
Date: Sun, 19 Jun 2016 15:20:34 +0000
Message-ID: <16313.c227002858@nixpkgs.nixlore.dev>
In-Reply-To: <16313@nixpkgs.nixlore.dev>
References: <16313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16313#issuecomment-227002858
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis fails due to missing pyside cache. I've run `nox-review` locally and had to disable `pyudev` tests due to the udev ctypes hack and missing `gccxml`. Using `LD_LIBRARY_PATH` will probably remove the need for the pyudev ctypes hack, not sure which is preferrable.

Reverse dependencies passes at least (though evemu did not build on master either) and the current PR Works For Me™.

Edited to add: since pyudev is a library, `LD_PRELOAD` would have to be done on each consumer, or somehow patched into the code.
