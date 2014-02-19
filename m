From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitk crashes xserver (with intel video drivers)
Date: Wed, 19 Feb 2014 10:39:43 +0000
Message-ID: <1783.c35485573@nixpkgs.nixlore.dev>
In-Reply-To: <1783@nixpkgs.nixlore.dev>
References: <1783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1783#issuecomment-35485573
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use kernel 3.12.11 

  boot.kernelPackages = pkgs.linuxPackages_3_12 // {
    virtualbox = pkgs.linuxPackages_3_12.virtualbox.override {
      enableExtensionPack = true;
    };
  };
