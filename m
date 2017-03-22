From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: golly: not drawing center area
Date: Wed, 22 Mar 2017 14:26:49 +0000
Message-ID: <24204.c288415382@nixpkgs.nixlore.dev>
In-Reply-To: <24204@nixpkgs.nixlore.dev>
References: <24204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24204#issuecomment-288415382
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is as far as I got from git, doesn't seem to want to compile, something with fpermissive.

```nix
pkgs.golly.overrideDerivation (attr: rec {
      version = "20170322";
      name = "golly-${version}";
      src = pkgs.fetchgit {
        url = "git://git.code.sf.net/p/golly/code";
        rev = "9d9c61b019759115559d9fac756a5d745f533b59";
        sha256 = "0wpg2wk17kn4qywjvwyjmf2s09c4bf5gm5rlxapb63n2cr867apc";
      };
      sourceRoot="code-9d9c61b/gui-wx/configure";
      NIX_CFLAGS_COMPILE = "-fpermissive";
      buildInputs = with pkgs; attr.buildInputs ++ [ autoconf automake ];
      preConfigure = ''
        ${attr.preConfigure}
        patchShebangs autogen.sh
        ./autogen.sh
      '';
    })
```
