From: "michelk" <michelk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: update from CRAN state at 2015-04-16T11:23:00+0100
Date: Fri, 17 Apr 2015 05:18:53 +0000
Message-ID: <7411.c93894883@nixpkgs.nixlore.dev>
In-Reply-To: <7411@nixpkgs.nixlore.dev>
References: <7411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7411#issuecomment-93894883
X-GitHub-Login: michelk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for evaluating. On my local machine, and in the test-builds, I noticed that gdal fails:

```
make[2]: Entering directory '/tmp/nix-build-gdal-1.11.2.drv-0/gdal-1.11.2/swig/python'
python setup.py install 
running install
error: can't create or remove files in install directory

The following error occurred while trying to add or remove files in the
installation directory:

    [Errno 13] Permission denied: '/nix/store/pbi1lgank10fy0xpjckbdpgacqw34dsz-python-        2.7.9/lib/python2.7/site-packages/test-easy-install-16991.write-test'
```

On my local machine I worked around it with given write access to that very directory, which did the trick; but I don't know how to properly fix that.

BTW. R version 3.2 has just been released.
