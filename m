From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No icons display in Inkscape, causes crash on opening dialogs
Date: Fri, 06 Sep 2019 23:44:29 +0000
Message-ID: <68185.c529048263@nixpkgs.nixlore.dev>
In-Reply-To: <68185@nixpkgs.nixlore.dev>
References: <68185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68185#issuecomment-529048263
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, it might also affect hook’s `deps` not being picked up correctly. Does the following work with `strictDeps` enabled?

```nix
self: super:
{
  inkscape = super.inkscape.overrideAttrs(old: rec {
    nativeBuildInputs = old.nativeBuildInputs ++ [ super.wrapGAppsHook ];
    buildInputs = old.buildInputs ++ [ super.gdk_pixbuf super.librsvg ];
  });
}
```
