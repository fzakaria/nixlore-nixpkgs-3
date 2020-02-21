From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.pyroute2: 0.5.7 -> 0.5.9
Date: Fri, 21 Feb 2020 06:06:55 +0000
Message-ID: <80691.r362415744@nixpkgs.nixlore.dev>
In-Reply-To: <80691@nixpkgs.nixlore.dev>
References: <80691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80691#pullrequestreview-362415744
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
```
[6 built, 17 copied (12.1 MiB), 2.6 MiB DL]
https://github.com/NixOS/nixpkgs/pull/80691
4 package built:
pulseaudio-dlna python27Packages.pyroute2 python37Packages.pyroute2 python38Packages.pyroute2
```
reported missing dependency in setup.py https://github.com/svinota/pyroute2/pull/679
```
$ ./results/python37Packages.pyroute2/bin/ss2
Traceback (most recent call last):
  File "/nix/store/7wsicyf6lf5z0fj8flxi5kkjg2pv1prf-python3.7-pyroute2-0.5.9/bin/.ss2-wrapped", line 28, in <module>
    import psutil
ModuleNotFoundError: No module named 'psutil'
```
I'll do a separate PR to address:
```
$ ./results/pulseaudio-dlna/bin/pulseaudio-dlna --help
Traceback (most recent call last):
  File "/nix/store/sr9x9f05qka1pvchv6pr3c8rmak9128b-pulseaudio-dlna-2017-11-01/bin/.pulseaudio-dlna-wrapped", line 6, in <module>
    from pulseaudio_dlna.__main__ import main
  File "/nix/store/sr9x9f05qka1pvchv6pr3c8rmak9128b-pulseaudio-dlna-2017-11-01/lib/python2.7/site-packages/pulseaudio_dlna/__init__.py", line 21, in <module>
    import pkg_resources
ImportError: No module named pkg_resources
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
