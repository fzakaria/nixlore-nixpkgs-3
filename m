From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg.libX11 - runtime dependency on xorg.libXcursor?
Date: Tue, 30 Jan 2024 08:02:03 +0000
Message-ID: <24137.c1916270738@nixpkgs.nixlore.dev>
In-Reply-To: <24137@nixpkgs.nixlore.dev>
References: <24137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24137#issuecomment-1916270738
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to do it in a single derivation, but yeah, multiple derivations may be easier.
Would that work with the xrender cycle, though? You'd have the following dependencies:

- libxrender → libx11
- libxcursor → libx11
- libxcursor → libxrender
- libx11+xcursor (the combined package) → libxrender

But you couldn't get libxrender to depend on libx11+xcursor.
