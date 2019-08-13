From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: add surfaceless egl platform
Date: Tue, 13 Aug 2019 15:07:20 +0000
Message-ID: <66542.c520875354@nixpkgs.nixlore.dev>
In-Reply-To: <66542@nixpkgs.nixlore.dev>
References: <66542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66542#issuecomment-520875354
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would love to use this from 19.03, but what do other things about backporting a change like this? I think the key question is whether mesa always prefers x11 to surfaceless.

Mesa takes the first one from the egl-platforms list when it can't detect the display:

https://github.com/mesa3d/mesa/blob/65ae86b85422ae0d41624dd56f935d85b0164a13/src/egl/main/egldisplay.c#L148-L181

surfaceless probably /should/ be first in that list so that we gracefully fall back on headless systems. But mesa itself uses "x11,wayland,drm,surfaceless" as the default order, so we should probably stick with that for now.
