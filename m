From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow 1.1 -> 1.3
Date: Thu, 14 Sep 2017 07:31:55 +0000
Message-ID: <29229.c329398583@nixpkgs.nixlore.dev>
In-Reply-To: <29229@nixpkgs.nixlore.dev>
References: <29229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29229#issuecomment-329398583
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, I see now, https://github.com/tensorflow/tensorboard/blob/master/tensorboard/pip_package/setup.py

At first I thought we should file issue there... But look,  nixpkgs (I looked at 17.09) have weird version too
```
  html5lib = buildPythonPackage (rec {
    version = "0.999999999";
    name = "html5lib-${version}";

    src = pkgs.fetchurl {
      url = "http://github.com/html5lib/html5lib-python/archive/${version}.tar.gz";
      sha256 = "09j6194f5mlnd5xwbavwvnndwl1x91jw74shxl6hcxjp4fxg3h05";
    };
```
Please, note, there are different number of nines ;)
I have no experience with python packaging, so I can't comment on this practice.
