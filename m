From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible to override libxml2 and libxslt with pythonSupport = false
Date: Sat, 09 Nov 2019 21:00:48 +0000
Message-ID: <73102.c552137156@nixpkgs.nixlore.dev>
In-Reply-To: <73102@nixpkgs.nixlore.dev>
References: <73102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73102#issuecomment-552137156
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh
Well we get an assertion when evaluating `libxslt` before we can access `.override`. And it seems like the problem was there from the beginning:
```nix
with import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/be31980848dee782c4504b88c57edcfbb72c6f6b.tar.gz") {
  config = {
    packageOverrides = pkgs: {
      libxslt = pkgs.libxslt.override { pythonSupport = false; };
      libxml2 = pkgs.libxml2.override { supportPython = false; };
    };
  };
};

libxslt
```
Maybe we should just remove the assertion?
