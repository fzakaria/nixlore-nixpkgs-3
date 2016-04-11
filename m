From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mygui: add withOgre argument
Date: Mon, 11 Apr 2016 13:54:40 +0000
Message-ID: <14593.c208354269@nixpkgs.nixlore.dev>
In-Reply-To: <14593@nixpkgs.nixlore.dev>
References: <14593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14593#issuecomment-208354269
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some testing I found out this:
- Currently MyGUI doesn't even build because its tools are broken (Boost is not linked properly).
- Demos are built but not installed, and therefore useless.
- MyGUI has OpenGL rendering engine in addition to Ogre (and dummy) one; `mesa` would certainly be in user's store when using MyGUI (because OpenGL) -- therefore we can safely add it as a dependency so the library would be (hopefully) more useful.
- I don't know how useful plugins are, but they are installed at least -- let's include them.

I've pushed my changes to https://github.com/abbradar/nixpkgs/commit/421380c1a10827d09d60797b1949abb28546568e -- what do you think?

(EDIT: "currently" here -- before this PR)
