From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Move to libglvnd for OpenGL
Date: Tue, 20 Mar 2018 14:50:21 +0000
Message-ID: <37369.c374626036@nixpkgs.nixlore.dev>
In-Reply-To: <37369@nixpkgs.nixlore.dev>
References: <37369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37369#issuecomment-374626036
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> host distribution can run any given version of a driver

True, but it's fairly easy to have several checkouts of nixpkgs tree.

> I only have Intel and modern Nvidia machines. You'd want to check `amdgpu-pro`, `ati_unfree` (not sure it works in NixOS) and a very old `legacy_173` nvidia driver -- the rest of NVIDIA should be covered by the generic builder (not immune of course).

I can check `ati_unfree` (it works if you patch NixOS `xserver` module a bit) and, possibly, `nvidiaLegacy173`. I don't have anything that runs `amdgpu-pro`.

> we can show warnings if something in `meta` exists, like `glUsed = true;` (and this `config` value is not set)

Nice. Actually, we can add that warning to `libGL` itself so that it would print it only when you install an app that uses it.

> Agreed but combined with warnings it could be better than just warnings -- people still know it can be problematic but sometimes it just works.

Okay, I see your point.

> Good idea actually --right now it'd be much more difficult to set all necessary paths for `nixGL`. Maybe I'll look into this (not in the near future though).

Do you mean this patchset will also break `nixGL` (not just -style, the original thing)? That would be unfortunate too.
