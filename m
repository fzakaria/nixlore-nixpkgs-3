From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnist: init at 2018-11-16
Date: Mon, 19 Nov 2018 05:20:11 +0000
Message-ID: <50448.c439774682@nixpkgs.nixlore.dev>
In-Reply-To: <50448@nixpkgs.nixlore.dev>
References: <50448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50448#issuecomment-439774682
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've discovered another way to create this. It's actually more minimal. Because the current derivation leaves the "srcs" still in the `/nix/store`, and ends up copying the data.

The below just creates symlinks to the individual data.

```nix
  let
    srcs = {
      train-images = fetchurl {
        url = "http://yann.lecun.com/exdb/mnist/train-images-idx3-ubyte.gz";
        sha256 = "029na81z5a1c9l1a8472dgshami6f2iixs3m2ji6ym6cffzwl3s4";
      };
      train-labels= fetchurl {
        url = "http://yann.lecun.com/exdb/mnist/train-labels-idx1-ubyte.gz";
        sha256 = "0p152200wwx0w65sqb65grb3v8ncjp230aykmvbbx2sm19556lim";
      };
      test-images= fetchurl {
        url = "http://yann.lecun.com/exdb/mnist/t10k-images-idx3-ubyte.gz";
        sha256 = "1rn4vfigaxn2ms24bf4jwzzflgp3hvz0gksvb8j7j70w19xjqhld";
      };
      test-labels= fetchurl {
        url = "http://yann.lecun.com/exdb/mnist/t10k-labels-idx1-ubyte.gz";
        sha256 = "1imf0i194ndjxzxdx87zlgn728xx3p1qhq1ssbmnvv005vwn1bpp";
      };
    };
  in
    linkFarm
    "mnist-2018-11-16"
    [
      { name = srcs.train-images.name; path = srcs.train-images; }
      { name = srcs.train-labels.name; path = srcs.train-labels; }
      { name = srcs.test-images.name; path = srcs.test-images; }
      { name = srcs.test-labels.name; path = srcs.test-labels; }
    ]
```

However I suspect this does not fit the conventions because there is no `maintainer` information nor is there any `version` information. Is there something equivalently simple? Or should I just swap the `cp` for `ln`?
