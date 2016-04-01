From: "Balletie" <Balletie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindfs: Let `mount` find `bindfs` mount helper
Date: Fri, 01 Apr 2016 17:55:22 +0000
Message-ID: <14302.c204490196@nixpkgs.nixlore.dev>
In-Reply-To: <14302@nixpkgs.nixlore.dev>
References: <14302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14302#issuecomment-204490196
X-GitHub-Login: Balletie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey cool, glad I could help :). By the way, for those on older versions of NixOS and who need to use specify mount-points with bindfs in their NixOS configuration, you can use this as a workaround:

``` nix
fileSystems."/path/to/mount-point" =
  { device = "/path/to/device";
    # FIXME: Hack to workaround "command not found" bug
    fsType = "fuse./run/current-system/sw/bin/bindfs";
    options = "ro,map=501/1000:@20/@10";
  };
```
