From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notion: 3-2019050101 -> 4.0.0
Date: Fri, 22 May 2020 13:29:53 +0000
Message-ID: <70610.c632691272@nixpkgs.nixlore.dev>
In-Reply-To: <70610@nixpkgs.nixlore.dev>
References: <70610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70610#issuecomment-632691272
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> out of curiousity, there are plans to support notion running on Wayland?

Short answer: no

Longer answer:

* The Wayland model and the X11 model are quite different. While I would love to have something that looks and works like Notion on Wayland, I think we shouldn't try to support both from one codebase. Instead, I think a 'Notion on Wayland' should be a rewrite. I'm not even sure it should be written in C.
* I think part of X's strength is its composability: you can mix-and-match the window manager, panel apps, task switching apps, screen capture and screenshot apps, etc etc. While Wayland's fundamentals seem quite stable, standardization for such integrations is happening but very much a work in progress. I don't think I want Notion to be anything but a window manager, so the question what to do/recommend for the other parts of the puzzle is not trivial.
* I have much more ideas for project than time to do them, so currently I don't have any particular plans on working on this myself ;)
