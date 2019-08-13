From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.imgaug doesn't build due to missing dependencies
Date: Tue, 13 Aug 2019 02:17:49 +0000
Message-ID: <61936.c520662331@nixpkgs.nixlore.dev>
In-Reply-To: <61936@nixpkgs.nixlore.dev>
References: <61936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61936#issuecomment-520662331
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `imgaug` needs to be fixed.

It needs some extra dependencies:

```
    install_requires=["scipy", "scikit-image>=0.14.2", "numpy>=1.15.0", "six", "imageio", "Pillow", "matplotlib",
                      "Shapely", "opencv-python-headless"],
```

This means we need to add in `imageio` and `Shapely`. Also `0.2.9` has changed to using `opencv-python-headless`.

The quickest way to deal with this is to rollback to 0.2.6, because at that point it actually worked.

https://github.com/aleju/imgaug/issues/379 - I'm asking whether the library can just work with the normal opencv3 bindings.
