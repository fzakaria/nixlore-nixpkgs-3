From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] package GNOME Builder
Date: Mon, 30 Jul 2018 22:31:12 +0000
Message-ID: <44217.c409033242@nixpkgs.nixlore.dev>
In-Reply-To: <44217@nixpkgs.nixlore.dev>
References: <44217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44217#issuecomment-409033242
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just submitted some patches upstream toward this effort, and we'll see what the maintainers think:

<https://gitlab.gnome.org/GNOME/gnome-builder/merge_requests/86>

I've pushed an additional commit to this PR that I think addresses all your review comments, although I'm still not sure how to tell whether a dependency is only needed at build-time or also at run-time, so I might still have the buildInputs and nativeBuildInputs split incorrectly. Anyway, feel free to squash the branch if you want.

I'd disabled flatpak because it didn't build (and I'll point out that #33270 also disabled flatpak) but it turns out a minor patch fixes that, so it's enabled now. I've added that to my upstream merge request too.

The problem I observed with the environment getting cleared is that when I have a project open in Builder, clicking the "Build" button fails because it can't find programs like pkg-config. But opening a terminal inside Builder and running the same build command succeeds. So I think Builder sets up the environment differently for build commands that it runs. And in fact there's a `clear-env` property in the Builder implementation that among other things sets `PATH` to whatever was chosen as `SAFE_PATH` at configure time, which I believe is winding up as `/bin:/usr/bin`. But I haven't traced things through carefully enough to prove that's what's going on or figure out what to do about it.

I've been talking with Christian Hergert about some of the issues I've been having, and regarding the build environment problem, he [suggests](https://mastodon.social/@hergertme/100462293837102342):

> implement an IdeRuntimeProvider that lets us specify those "containers of tools" with some description file. Then you'd set your projects runtime to that instead of "Host".

I think that may be something I can tackle...
