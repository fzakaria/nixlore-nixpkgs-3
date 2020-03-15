From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cura: 4.4.0 -> 4.5.0
Date: Sun, 15 Mar 2020 17:44:09 +0000
Message-ID: <82196.c599241814@nixpkgs.nixlore.dev>
In-Reply-To: <82196@nixpkgs.nixlore.dev>
References: <82196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82196#issuecomment-599241814
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not part of your PR, but cura isn't properly wrapped, it's picking up other python packages:

@jonringer Right, the problem with that is (you probably know that, just writing it down extra clearly for myself and others):

`nix-review` builds for this PR all packages afffected by the update (which is Python 3.7 packages but also 3.8):

```
6 package built:
cura curaengine python37Packages.libarcus python37Packages.uranium python38Packages.libarcus python38Packages.uranium
```

And then `nix-review` puts them all on `PYTHONPATH`:

```
[nix-shell:~/.cache/nixpkgs-review/pr-82196]$ echo $PYTHONPATH
/nix/store/9cgd8d2wzh0y1d8r7ii27yqah7mxiqbw-python3.8-libarcus-4.5.0/lib/python3.8/site-packages:...
```

And then cura/Python picks them up and crashes.

Is this an issue with Cura's wrapping though? It happens even with plain `python3.7`:

```
[nix-shell:~/.cache/nixpkgs-review/pr-82196]$ python3.7
Python 3.7.6 (default, Dec 18 2019, 19:23:55) 
[GCC 9.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import sys
>>> sys.path
['', '/nix/store/9cgd8d2wzh0y1d8r7ii27yqah7mxiqbw-python3.8-libarcus-4.5.0/lib/python3.8/site-packages', '/nix/store/rs7ah1yr4x4gyd0gf48hykp6lcg9mc9h-python3.8-sip-4.19.18/lib/python3.8/site-packages', '/nix/store/k82p3h05vbca3k5f1in5iavgbqxq03bm-python3-3.8.2/lib/python3.8/site-packages', '/nix/store/ln2v42znyh3n0cck1b3gjap7q4f03y7v-python3.8-uranium-4.5.0/lib/python3.8/site-packages', '/nix/store/d4xmm1xrlczhibhqimwfhg7wzc114132-python3.8-dbus-python-1.2.12/lib/python3.8/site-packages', '/nix/store/6fral947x6s9arrhk81cxy2fhvj8fir3-python3.8-PyQt5.sip-4.19.18/lib/python3.8/site-packages', '/nix/store/gscy7l3kfbcqlmbv2v5w7p7f3mbpyyvs-python3.8-pyqt-5.13.0/lib/python3.8/site-packages', '/nix/store/qrdy78g9kvlccjq7w81b84206dw75y1x-python3.8-numpy-1.18.1/lib/python3.8/site-packages', '/nix/store/x4hdmagmwd33m9c7ajs5abqc07mr7976-python3.8-scipy-1.4.1/lib/python3.8/site-packages', '/nix/store/rbcz5kgf39xbws64vqhfzxfh1yjh7hhj-python3.8-Shapely-1.6.4.post2/lib/python3.8/site-packages', '/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/lib/python37.zip', '/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/lib/python3.7', '/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/lib/python3.7/lib-dynload', '/nix/store/xb1mp0f16lv23rwhfdc1665v5r20jfmm-python3-3.7.6/lib/python3.7/site-packages']

>>> import Arcus
Segmentation fault (core dumped)
```

Isn't this a fundamental problem with `nix-review` putting everything into 1 shell?
