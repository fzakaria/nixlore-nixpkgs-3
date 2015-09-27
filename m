From: "Mayeu" <Mayeu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox and VLC segfaults related to QT_PLUGIN_PATH
Date: Sun, 27 Sep 2015 09:26:05 +0000
Message-ID: <9732.c143532920@nixpkgs.nixlore.dev>
In-Reply-To: <9732@nixpkgs.nixlore.dev>
References: <9732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9732#issuecomment-143532920
X-GitHub-Login: Mayeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to do the following:

``` nix
  boot.kernelPackages = pkgs.linuxPackages // {
    version = "3.18.16";
    src = pkgs.fetchurl {
      url = "mirror://kernel/linux/kernel/v3.x/linux-3.18.16.tar.xz";
      sha256 = "0c2530amgsk29ina9mfvlncki64w0zs16d2k8bghq3fv9k2qv3nr";                                                                       
    };  
  }; 
```

But it does not actually override my kernel, nothing is rebuild/activated when rebuilding.
