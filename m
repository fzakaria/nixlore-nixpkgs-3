From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Update and introduce Godot and godot_headers
Date: Mon, 19 Mar 2018 12:50:58 +0000
Message-ID: <34971.c374200578@nixpkgs.nixlore.dev>
In-Reply-To: <34971@nixpkgs.nixlore.dev>
References: <34971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34971#issuecomment-374200578
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Just two little things before retriggering a rebuild:
1. I think you can remove lines 6-7 and replace the + at the beginning of lines 13-14 with spaces, this should make the patch easier to read :) (not really important though)
2. More importantly, the package currently requires `gcc5` for building, which means additional load on ofborg (as indicated by the now-deleted comment of ofborg that pointed to a timeout during the build of `gcc5`). As [AUR's package for godot](https://aur.archlinux.org/packages/godot/) appears not to force gcc5, do you know whether this package would also build with the default gcc? :)
