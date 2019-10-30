From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Tifffile
Date: Wed, 30 Oct 2019 17:46:17 +0000
Message-ID: <62755.rc340766899@nixpkgs.nixlore.dev>
In-Reply-To: <62755.rc340662085@nixpkgs.nixlore.dev>
References: <62755@nixpkgs.nixlore.dev> <62755.rc340662085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62755#discussion_r340766899
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tifffile/default.nix b/pkgs/development/python-modules/tifffile/default.nix
> @@ -22,12 +23,12 @@ buildPythonPackage rec {
>      pytest
>    '';
>  
> -  propagatedBuildInputs = [ numpy ]
> +  propagatedBuildInputs = [ numpy imagecodecs-lite ]
>      ++ lib.optional isPy27 [ futures enum34 pathlib ];

According to README on PYPI, imagecodes is optional (https://pypi.org/project/tifffile/). Here's setup.py:

```
install_requires=[
        'numpy>=1.11.3',
        'pathlib;python_version=="2.7"',
        'enum34;python_version=="2.7"',
        'futures;python_version=="2.7"',
        # require imagecodecs on Windows only
        imagecodecs + ';platform_system=="Windows"',
    ],
    extras_require={
        'all': ['matplotlib>=2.2', imagecodecs],
    },
    tests_require=['pytest', imagecodecs,
                   'czifile', 'cmapfile', 'oiffile', 'lfdfiles'],
```
