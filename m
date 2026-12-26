From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: renpy and renpyMinimal don't evaluate due to sphinx and python version mismatch
Date: Sat, 26 Dec 2026 06:28:02 +0000
Message-ID: <607240.c8086575346@nixpkgs.nixlore.dev>
In-Reply-To: <607240@nixpkgs.nixlore.dev>
References: <607240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607240#issuecomment-8086575346
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226062802.oBby7tsXsxJA-KsbR8IxzOV7wy8ag3jKLp8BQ1H3hk0@z>

> For now try `renpy.override { withDoc = false; }`.

It does not work, Notably, using `renpyMinimal` already disables docs, and I noted already that it's also affected. This seems to not be an issue just with including `sphinx` in `pythonBuildTime` (which only happens when docs are enabled), but rather the error happens earlier, where it's pulled in via an indirect dependency chain (i.e. something else that renpy depends on uses `sphinxHook` as part of its build process).
