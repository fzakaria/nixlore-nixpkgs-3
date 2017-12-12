From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bumblebee not working with Steam?
Date: Tue, 12 Dec 2017 20:27:50 +0000
Message-ID: <32550.c351183927@nixpkgs.nixlore.dev>
In-Reply-To: <32550@nixpkgs.nixlore.dev>
References: <32550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32550#issuecomment-351183927
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I almost forgot that you probably want to enable primus in the steam-chrootenv with an overlay or override. Something like:

    mySteam = pkgs.steamPackages.steam-chrootenv.override {
      withPrimus = true;
    };
