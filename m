From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] New Fontconfig NixOS module, with fontconfig-ultimate
Date: Sun, 07 Dec 2014 19:21:51 +0000
Message-ID: <5194.c65949610@nixpkgs.nixlore.dev>
In-Reply-To: <5194@nixpkgs.nixlore.dev>
References: <5194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5194#issuecomment-65949610
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman I think what you are seeing is pretty typical subpixel rendering. (Red fringes on the right, blue fringes on the left. The latter is hard to see because of the black background, but it's there. If you are seeing the colors on the opposite sides, you have one of the less-common BGR LCDs.) That commit is on the master branch, so it's possible that you are seeing some issue with the user configuration only being partly respected.

OpenGL _should_ be orthogonal to any rendering issues. I'm not familiar with the details of gnome-shell, but Qt renders text in OpenGL mode by using FreeType to generate textures. If gnome-shell uses FreeType, it's likely doing something similar; all FreeType really knows how to do is render glyphs to an image buffer.
