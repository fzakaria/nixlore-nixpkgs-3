From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshot-qt: add new package, version 2.0.7
Date: Sun, 17 Jul 2016 17:27:15 +0000
Message-ID: <16098.c233193241@nixpkgs.nixlore.dev>
In-Reply-To: <16098@nixpkgs.nixlore.dev>
References: <16098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16098#issuecomment-233193241
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Frederik,

> python3 comes with python3Packages, so please drop python3 here.

fixed

> ${python3}/bin/python3 -> ${python.interpreter}

fixed

> you can use here stdenv.lib.makeLibraryPath

I tried and did not figure it out.  Also I haven't found any example of
doing this with PYTHONPATH, it is always without makeLibraryPath.

> Thanks for the PR. Apologies for reviewing it this late.

I thank you for your time and help!

> Could you put unittest-cpp in a separate commit

fixed

> and name the commits according to the contributing guidelines.

fixed

> oh and cc me when that's done. It looks like it is to be ready to
> merged then.

I implemented your suggestions, built and tested openshot-qt and it
worked fine.  Then I rebased on top of master and after that I get the
following error:

-- Detecting CXX compile features
Error: Failed to determine the detail of your Qt installation. Try again
using
the --verbose flag to see more detail about the problem.
Querying qmake about your Qt installation...
Determining the details of your Qt installation...
/nix/store/517s8rgjl7yda8s3kfzlxnp0zapsix13-qtbase-5.5.1-dev/bin/qmake
-o qtdetail.mk qtdetail.pro
Could not find qmake configuration file linux-g++.
Error processing project file: qtdetail.pro
builder for
‘/nix/store/dqbdd8fl5dhc6jshfzvz3hq4xfm39ixr-python3.5-PyQt-5.5.1.drv’
failed with exit code 1
cannot build derivation
‘/nix/store/fsqnnbhwg4p2f67ijampxqzw7hcd11w0-openshot-qt-2.0.7.drv’: 1
dependencies couldn't be built
error: build of
‘/nix/store/fsqnnbhwg4p2f67ijampxqzw7hcd11w0-openshot-qt-2.0.7.drv’
failed

This looks like a problem with the HEAD in python3.5-PyQt-5.5.1.  I have
no idea what to do about this and I think this is out of scope for the
openshot-qt nix package.
