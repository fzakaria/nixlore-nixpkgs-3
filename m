From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-twitch: init a unstable-2019-05-20
Date: Tue, 29 Oct 2019 09:24:09 +0000
Message-ID: <72217.r308360080@nixpkgs.nixlore.dev>
In-Reply-To: <72217@nixpkgs.nixlore.dev>
References: <72217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72217#pullrequestreview-308360080
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm noticing this program has optional backends, though I believe you need to build it with one?

So please add the appropriate gstreamer deps for that backend
* https://github.com/vinszent/gnome-twitch/tree/d3a5c92b3599850051691775ee5a655652f7ac94#player-backend---gstreamer-cairo--gstreamer-opengl

and `mesonFlags`
* https://github.com/vinszent/gnome-twitch/blob/d3a5c92b3599850051691775ee5a655652f7ac94/meson_options.txt#L2

Not sure if the clutter backend is desired also.
