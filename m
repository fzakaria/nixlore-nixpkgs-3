From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.pyqt5 is broken on master
Date: Sun, 17 Jul 2016 18:30:04 +0000
Message-ID: <17045.c233196334@nixpkgs.nixlore.dev>
In-Reply-To: <17045@nixpkgs.nixlore.dev>
References: <17045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17045#issuecomment-233196334
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is a qmake in a tmp folder correct?
Ah yes, its created during the build.

```
Error: Failed to determine the detail of your Qt installation. Try again using
the --verbose flag to see more detail about the problem.
Querying qmake about your Qt installation...
Determining the details of your Qt installation...
/tmp/nix-build-python3.5-PyQt-5.5.1.drv-0/tmp.lCVdYMDn0I/bin/qmake -o qtdetail.mk qtdetail.pro
Could not find qmake configuration file linux-g++.
Error processing project file: qtdetail.pro
builder for ‘/nix/store/d1va4yd70akmvqwlknsy25kf8c7rqlhn-python3.5-PyQt-5.5.1.drv’ failed with exit code 1
error: build of ‘/nix/store/d1va4yd70akmvqwlknsy25kf8c7rqlhn-python3.5-PyQt-5.5.1.drv’ failed
```
