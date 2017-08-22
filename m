From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Meson/ninja setup hooks
Date: Tue, 22 Aug 2017 13:53:46 +0000
Message-ID: <28444.c324033323@nixpkgs.nixlore.dev>
In-Reply-To: <28444@nixpkgs.nixlore.dev>
References: <28444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28444#issuecomment-324033323
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I noticed is that `ninja install` strips the entire rpath from all the binaries. 
I added a patch to the meson I used to build, but there should probably be a better solution (it does this for some kind of reason, I think).

```nix
meson.overrideDerivation (attrs: {
  postPatch = ''
    sed -i -e 's|e.fix_rpath(install_rpath)||' mesonbuild/scripts/meson_install.py
  '';
})
```
