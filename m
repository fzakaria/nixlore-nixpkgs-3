From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.6 tensorflowWithCuda cannot be imported due to being unable to find libcublas.so.8.0
Date: Tue, 31 Oct 2017 09:18:10 +0000
Message-ID: <31027.c340704113@nixpkgs.nixlore.dev>
In-Reply-To: <31027@nixpkgs.nixlore.dev>
References: <31027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31027#issuecomment-340704113
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also wanted to note that:

Using tensorflowWithCuda along with matplotlib results in this error when matplotlib is imported after tensorflow is:
```
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/mlz868r5mxpnfh4a8fh00xwscbpwniz5-python3.5-matplotlib-2.0.0/lib/python3.5/site-packages/matplotlib/pyplot.py", line 37, in <module>
    from matplotlib.figure import Figure, figaspect
  File "/nix/store/mlz868r5mxpnfh4a8fh00xwscbpwniz5-python3.5-matplotlib-2.0.0/lib/python3.5/site-packages/matplotlib/figure.py", line 35, in <module>
    from matplotlib import image as mimage
  File "/nix/store/mlz868r5mxpnfh4a8fh00xwscbpwniz5-python3.5-matplotlib-2.0.0/lib/python3.5/site-packages/matplotlib/image.py", line 27, in <module>
    import matplotlib._image as _image
ImportError: /nix/store/i4kxa8abq1r1isy3kd73chi33nhmq0lv-gcc-4.9.4-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.21' not found (required by /nix/store/mlz868r5mxpnfh4a8fh00xwscbpwniz5-python3.5-matplotlib-2.0.0/lib/python3.5/site-packages/matplotlib/_image.cpython-35m-x86_64-linux-gnu.so)
```
In fact matplotlib doesn't appear to work with tensorflowWithCuda even if it is imported beforehand. I found this at 17.03 channel 630dbfe672164eeaf4bc822226cbb3ad7c1b0805.

(I figured out one thing, make sure to always explicitly set the mpl backend now).
