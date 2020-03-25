From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Add option to enable ozone (for Wayland)
Date: Wed, 25 Mar 2020 19:04:36 +0000
Message-ID: <82919.c604028805@nixpkgs.nixlore.dev>
In-Reply-To: <82919@nixpkgs.nixlore.dev>
References: <82919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82919#issuecomment-604028805
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@artemist thanks for the update and sorry about the additional circumstances :o

I think the best solution would be to add `ozone_platform_gbm = false`. I'm not familiar how that platform works but from the [documentation](https://source.chromium.org/chromium/chromium/src/+/master:docs/ozone_overview.md?q=use_system_minigbm&ss=chromium%2Fchromium%2Fsrc&originalUrl=https:%2F%2Fcs.chromium.org%2F) it seems mostly relevant for Chom(e|ium) OS and might not even work on other systems.

At least for `GBM_BO_USE_TEXTURING` there is a [merge request](https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/2067) but it seems unlikely to be merged anytime soon. If I understand it correctly `minigbm` is a GBM implementation from Chomium OS and apparently it does diverge from other implementations.

> If I don't use the system gbm Chrome will not start as it is unable to find libgbm.so (which should be in mesa)

In that case it should theoretically work if we add `libgbm.so` to the installPhase (since we copy the files manually) but using  `ozone_platform_gbm = false` is probably still better and easier for now.

**Update:** I just found [this blog post](https://www.collabora.com/news-and-blog/blog/2017/11/27/running-chromium-with-ozone-gbm-on-gnu-linux/) which suggests that the GBM backend works on GNU/Linux but it also seems to confirm that we're probably better of with  `ozone_platform_gbm = false` for now.
