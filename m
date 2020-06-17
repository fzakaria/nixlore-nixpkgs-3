From: "toyo-chi" <toyo-chi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bomi player broken
Date: Wed, 17 Jun 2020 13:31:37 +0000
Message-ID: <57532.c645375484@nixpkgs.nixlore.dev>
In-Reply-To: <57532@nixpkgs.nixlore.dev>
References: <57532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57532#issuecomment-645375484
X-GitHub-Login: toyo-chi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bomi from NixOS still returns error on launch. So still important (at least to me).

If anybody wants to build it locally, you can use this:

```
self: super: {
  bomi = super.bomi.overrideAttrs (oldAttrs: rec {
    patches = oldAttrs.patches ++ [
      (self.pkgs.fetchurl rec {
        name = "qml_internal_types.patch";
        url = "https://aur.archlinux.org/cgit/aur.git/plain/${name}?h=bomi";
        sha256 = "14xnjp6c3i066h9s9i8zbbnx3xilzicsnmjvrr0372madi0qa79v";
      })
    ];
  });
} 
```
