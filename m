From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Which Chromium flavors to build on Hydra?
Date: Mon, 13 Apr 2020 12:25:59 +0000
Message-ID: <82443.c612877719@nixpkgs.nixlore.dev>
In-Reply-To: <82443@nixpkgs.nixlore.dev>
References: <82443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82443#issuecomment-612877719
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's now a draft for `chromium-vaapi`: https://github.com/NixOS/nixpkgs/pull/85076
But IMO (and as already discussed in that PR) `chromium-vaapi` isn't really worth the overhead (building +  maintaining). Therefore I'm more in favor of enabling VA-API by default (vs. an additional package)

As an alternative I considered adding `chromium-experimental` with Ozone + VA-API (and possibly additional features). I'd prefer that approach, but unfortunately that works less reliable and seems not ready for Nixpkgs yet (e.g. it required custom patches or a Nixpkgs package for `minigbm` when I tested it with M80).

Back to enabling VA-API by default:
One issue is that Chromium seems to lacks a more fine grained control than `ignore-gpu-blacklist` (which ignores [all entries](https://source.chromium.org/chromium/chromium/src/+/master:gpu/config/software_rendering_list.json?originalUrl=https:%2F%2Fcs.chromium.org%2F) - not just VA-API - which is mainly important as some users might already use that flag for other purposes). Another issue is that VA-API causes some overhead to maintain (e.g. M81 required two additional patches: https://github.com/NixOS/nixpkgs/commit/b533f103452d5f39dace33a1b76ff88ac8f0f21f) and might break as it is not officially supported. Therefore I'd suggest that we try to enable it by default as an experimental feature, but disable it again if it causes too many problems. It is important to note that VA-API was already enabled once by default and that didn't work out. However, I think if we discuss this first, run some tests before enabling it, and don't backport it to stable right away we should be able to merge such a change without causing too many problems at once (which would require reverting that change).

E.g. one interesting possibility to look into would be to enable `disable-accelerated-video-decode` and `disable-accelerated-video-encode` by default. If that works as expected this shouldn't break any existing setups, even with `ignore-gpu-blacklist`.
