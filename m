From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix cairocffi build
Date: Sun, 10 Mar 2019 10:27:53 +0000
Message-ID: <56839.c471275347@nixpkgs.nixlore.dev>
In-Reply-To: <56839@nixpkgs.nixlore.dev>
References: <56839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56839#issuecomment-471275347
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed three commits on top of your branch:

* `8d23630`: `qasm2image` doesn't support [Python older than 3.5](https://github.com/nelimee/qasm2image/blob/2c01756946ba9782973359dbd7bbf6651af6bee5/setup.py#L128). It's more obvious to raise an error since this package doesn't support old Python rather than breaking the evaluation when trying to use the `cairocffi` derivation.

* `ad550de`: move the entire `cairocffi` build instructions into a `generic` function that is invoked for cairocffi 1.0 and 0.9. The older version should be supported for now to keep older software like thumbor working. I'd probably revert that before 19.09 as [Python 2.x will be dropped by the end of the  year](https://pythonclock.org/).

  This affects the following packages:
  * `cairosvg1`: Built with `cairocffi` 1.x by default, but when using Python 2.x (which is still supported here), `cairocffi` can be overridden by `cairocffi_0_9`. (Also wondering if we should add a `cairosvg1_py2` to make this more obvious.
   * `thumbor`: Python 3.x support is in progress, but until then we can only build with Python 2 here.
   * `graphite-api` with Python 2.x (`nix-build -E 'with import ./. {}; pythonPackages.graphite_api.override { cairocffi = pythonPackages.cairocffi_0_9; }'`)
   * `graphite_web` (doesn't work with Python 3.x)
   * and probably some more...

* `da86a8e`: unbreak `thumbor` (by using `cairocffi_0_9` and adding some minor fixes to the test suite).

@FRidh @avnik it would be great if you could review this as well :)
