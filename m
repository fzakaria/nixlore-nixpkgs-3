From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.isort: Add explicit setuptools dep and bin test
Date: Tue, 25 Feb 2020 12:39:25 +0000
Message-ID: <72204.c590846611@nixpkgs.nixlore.dev>
In-Reply-To: <72204@nixpkgs.nixlore.dev>
References: <72204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72204#issuecomment-590846611
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noting for discoverability that the problem that this PR fixes shows up on NixOS 19.09 with the following traceback:
```
Traceback (most recent call last):
  File "/nix/store/36xszzy4hrhnl2rfv9m945ib0g42sabg-python3.7-isort-4.3.20/bin/.isort-wrapped", line 7, in <module>
    from isort.main import main
  File "/nix/store/47c892k7bxb87z0m915xv411cacwr4a2-python3-3.7.5-env/lib/python3.7/site-packages/isort/main.py", line 29, in <module>
    import setuptools
ModuleNotFoundError: No module named 'setuptools'
```
