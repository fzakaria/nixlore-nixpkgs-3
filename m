From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mask `hostname`, `whoami` and `date` in builds
Date: Tue, 19 Mar 2019 20:02:01 +0000
Message-ID: <22849.c474555518@nixpkgs.nixlore.dev>
In-Reply-To: <22849@nixpkgs.nixlore.dev>
References: <22849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22849#issuecomment-474555518
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we have a setup hook that sets `LD_PRELOAD` or [`DYLD_INSERT_LIBRARIES`](https://stackoverflow.com/a/9065420) (depending on platform) to use libfaketime (with `SOURCE_DATE_EPOCH`) everywhere? It seems more robust than hunting and patching every last place that sets dates.
