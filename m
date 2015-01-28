From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] New linuxPackages_custom helper function
Date: Wed, 28 Jan 2015 11:32:16 +0000
Message-ID: <5999.c71819608@nixpkgs.nixlore.dev>
In-Reply-To: <5999@nixpkgs.nixlore.dev>
References: <5999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5999#issuecomment-71819608
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an example, I use linuxPackages_custom in my /etc/nixos/configuration.nix as in the example below. Is there another configuration option that achieves the same and is already included in NixOS?

boot.kernelPackages = pkgs.linuxPackages_custom {
    version = "3.18.1-xen";
    src = pkgs.fetchurl {
      url = "mirror://kernel/linux/kernel/v3.x/linux-3.18.1.tar.xz";
      sha256 = "13m0s2m0zg304w86yvcmxgbjl41c4kc420044avi8rnr1xwcscsq";
    };
    configfile = /etc/nixos/customKernel.config;
  };
