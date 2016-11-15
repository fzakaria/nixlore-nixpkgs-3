From: "mikael-andersson" <mikael-andersson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Required NixOS packages to build wine from source
Date: Tue, 15 Nov 2016 00:10:16 +0000
Message-ID: <20283.c260505493@nixpkgs.nixlore.dev>
In-Reply-To: <20283@nixpkgs.nixlore.dev>
References: <20283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20283#issuecomment-260505493
X-GitHub-Login: mikael-andersson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @vcunat. 

This did not work. I can run rebuild switch fine but nothing happens, i.e. the wine version below is not downloaded and installed.

nixpkgs.config.packageOverrides = pkgs: rec {
myWine = pkgs.wine.overrideDerivation (oldAttrs: {
    name = "wine-1.9.23";
    src = pkgs.fetchurl {
      url = "https://dl.winehq.org/wine/source/1.9/wine-1.9.23.tar.bz2";
      sha256 = "";
      };
    patches = [];
  });
};

What am I doing wrong?
