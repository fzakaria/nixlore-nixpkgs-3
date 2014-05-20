From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding SweetHome3D, TexturesLibraryEditor, FurnitureLibraryEditor
Date: Tue, 20 May 2014 20:59:07 +0000
Message-ID: <2278.c43682175@nixpkgs.nixlore.dev>
In-Reply-To: <2278@nixpkgs.nixlore.dev>
References: <2278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2278#issuecomment-43682175
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some nitpick: The package names are not according to the packaging guidelines (http://nixos.org/nixpkgs/manual/#idm140246042726080):

```
$ nix-env -f. -qaP | grep -i sweethome
sweetHome3d.furnitureLibraryEditor                                  FurnitureLibraryEditor-1.13
sweetHome3d.application                                             SweetHome3D-4.3.1
sweetHome3d.texturesLibraryEditor                                   TexturesLibraryEditor-1.3
```

Basically, we should use lower-case for attributes and package names. And attrname and package name should match. I think the plugin names should start with "sweethome3d-" to give them some "context" on their own. Say, if you search without the attrnames, "FurnitureLibraryEditor" isn't very informative, I think. If it was me that wrote this, I would even go so far as to drop the recurseIntoAttr, to be able to provide matching attr / package names...

Also, please be consistent with the whitespace, always have space around brackets, not just the opening brackets.
