From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] wxGTK: use GTK 3 by default
Date: Tue, 19 Nov 2019 23:29:06 +0000
Message-ID: <73145.c555763968@nixpkgs.nixlore.dev>
In-Reply-To: <73145@nixpkgs.nixlore.dev>
References: <73145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73145#issuecomment-555763968
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when you get
`No GSettings schemas are installed on the system`

see https://nixos.org/nixpkgs/manual/#ssec-gnome-common-issues and the rest of the GNOME docs.

It needs `wrapGAppsHook` in `nativeBuildInputs` and some other package that provides the gsettings schema. I'm guessing it's probably the filechooser so you'll want `wxGTK.gtk`.
(also note glib is needed for its hook too)

@lopsided98 The gtk2 version of the apps maybe used GConf, so yes, doing I've instructed in the previous comment is the only way to land this PR without regressions.

It also seems @Evils-Devils has done a great job of testing it as well.
