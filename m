From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `kitty` complains about missing EGL under Wayland
Date: Mon, 27 May 2019 21:25:30 +0000
Message-ID: <61470.c496308294@nixpkgs.nixlore.dev>
In-Reply-To: <61470@nixpkgs.nixlore.dev>
References: <61470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61470#issuecomment-496308294
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danieldk Interesting, good finds! I had noticed GLFW was involved, but it seemed like I could only build it with X11 or Wayland support, not both. Clearly I don't understand how it works.

Anyway, I use sway, so I'd be fine to not have window controls. I would've expected them to sniff that they were in a DE that wants window decorations and enable them, but maybe the Wayland support just isn't that mature yet. As for flickering, I'm not sure, I know of some Sway bugs around client redraws, but don't really know what the situation or expectations are under GNOME these days.
