From: "nicolaisingh" <nicolaisingh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quodlibet-full fails to install on nixos-unstable
Date: Sat, 22 May 2021 09:18:30 +0000
Message-ID: <53938.c846380406@nixpkgs.nixlore.dev>
In-Reply-To: <53938@nixpkgs.nixlore.dev>
References: <53938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53938#issuecomment-846380406
X-GitHub-Login: nicolaisingh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**EDIT**: Kindly ignore this comment, didn't notice that I was using the deprecated `nixpkgs-channels` repository.

Hi, I'm encountering the same errors as reported previously.  In case anyone else is experiencing the same, I was able to fix them using:
```
unstable.quodlibet-full.overrideAttrs(oldAttrs: rec {
  buildInputs = oldAttrs.buildInputs ++ [ librsvg ];
  nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ gnome3.adwaita-icon-theme ];
  pytestFlags = oldAttrs.pytestFlags ++ [ "--ignore=tests/test_po.py" ];
})
```
