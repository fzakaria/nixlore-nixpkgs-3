From: "rileyinman" <rileyinman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No icons display in Inkscape, causes crash on opening dialogs
Date: Fri, 06 Sep 2019 21:56:45 +0000
Message-ID: <68185.c529027822@nixpkgs.nixlore.dev>
In-Reply-To: <68185@nixpkgs.nixlore.dev>
References: <68185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68185#issuecomment-529027822
X-GitHub-Login: rileyinman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Sorry, I should have mentioned - I already tried the following overlay for inkscape
```
self: super:
{
  inkscape = super.inkscape.overrideAttrs(old: rec {
    nativeBuildInputs = old.nativeBuildInputs ++ [ super.wrapGAppsHook ];
    buildInputs = old.buildInputs ++ [ super.gdk_pixbuf ];
  });
}
```
after reading the gdk-pixbuf issue and related ones. Unfortunately it didn't seem to change anything after rebuilding and compiling.

One of my computers is running sway (launched via startx) and the other i3 + sddm.
