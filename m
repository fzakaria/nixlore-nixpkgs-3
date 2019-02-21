From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyopencl: fix build
Date: Thu, 21 Feb 2019 11:46:42 +0000
Message-ID: <56082.c465970449@nixpkgs.nixlore.dev>
In-Reply-To: <56082@nixpkgs.nixlore.dev>
References: <56082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56082#issuecomment-465970449
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I'm afraid that this isn't that easy: we need `pkgs.pybind11` as build input (otherwise the compilation will fail as posted above), however we *need* `pythonPackages.pybind11` as well, otherwise the build will break with the following error:

```
...
File "setup.py", line 51, in __str__
    import pybind11
ModuleNotFoundError: No module named 'pybind11'
```

Admittedly I'm not that experienced with the `pybind11` integration, so I'm not 100% sure what else to do (instead of using the current approach from this PR).
