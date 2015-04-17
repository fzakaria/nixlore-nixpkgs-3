From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: update from CRAN state at 2015-04-16T11:23:00+0100
Date: Fri, 17 Apr 2015 13:33:38 +0000
Message-ID: <7411.c93986888@nixpkgs.nixlore.dev>
In-Reply-To: <7411@nixpkgs.nixlore.dev>
References: <7411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7411#issuecomment-93986888
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, this is a bug in `gdal` that should be fixed upstream. The build is not supposed to create files in the python hierarchy. My guess is that the `install` target doesn't honor the prefix that was configured for the build. IMHO, the only way to remedy that issue is to patch the source code (and, preferably, to submit that patch to the package authors for inclusion in a new release).
