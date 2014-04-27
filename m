From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Not very helpful build error
Date: Sun, 27 Apr 2014 10:18:41 +0000
Message-ID: <2419.c41492922@nixpkgs.nixlore.dev>
In-Reply-To: <2419@nixpkgs.nixlore.dev>
References: <2419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2419#issuecomment-41492922
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did "nix-env -u '*'" and got a similar error. But in my case, if I look a bit further back in the log, I see the reason for the error:

```
*** Downloading ‘http://hydra.nixos.org/nar/4c2vdhnlcj3a09w8i3n5d2im8zl5fj1g-perl-Compress-Raw-Zlib-2.065’ to ‘/nix/store/4c2vdhnlcj3a09w8i3n5d2im8zl5fj1g-perl-Compress-Raw-Zlib-2.065’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found

bzip2: Compressed file ends unexpectedly;
        perhaps it is corrupted?  *Possible* reason follows.
bzip2: Inappropriate ioctl for device
        Input file = (stdin), output file = (stdout)

It is possible that the compressed file(s) have become corrupted.
You can use the -tvv option to test integrity of such files.

You can use the `bzip2recover' program to attempt to recover
data from undamaged sections of corrupted files.

error: unexpected end-of-file
download of `http://hydra.nixos.org/nar/4c2vdhnlcj3a09w8i3n5d2im8zl5fj1g-perl-Compress-Raw-Zlib-2.065' failed: No such file or directory
could not download ‘/nix/store/4c2vdhnlcj3a09w8i3n5d2im8zl5fj1g-perl-Compress-Raw-Zlib-2.065’ from any binary cache
fetching path `/nix/store/4c2vdhnlcj3a09w8i3n5d2im8zl5fj1g-perl-Compress-Raw-Zlib-2.065' failed with exit code 1
fetching path `/nix/store/6n11b6bzdifkknvkhda7ybbym78q5v9c-perl-Clone-0.36'...
killing process 5656
killing process 5656: No such process
killing process 5641
fetching path `/nix/store/rb48xgbfhq29151n0xiyd5jkx0da7c1x-darcs-2.8.4'...
fetching path `/nix/store/yb7ijdvxm8cc8jy2kn8bg76irx285zif-bazaar-2.6.0'...
killing process 5661
killing process 5661: No such process
killing process 5662
killing process 5636
killing process 5631
error: path `/nix/store/7qqm9lll1930cyz96sziscb280alfav2-hydra-0.1pre1714-d947527' does not exist and cannot be created
```

Maybe it's a download issue in your case too?
