From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.armv7l-hf-multiplatform.talloc fails to build on aarch64
Date: Tue, 02 Jun 2020 15:58:23 +0000
Message-ID: <63043.c637645320@nixpkgs.nixlore.dev>
In-Reply-To: <63043@nixpkgs.nixlore.dev>
References: <63043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63043#issuecomment-637645320
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still fails, although it now gets a bit further before failing in a different way:
```
...
Checking if compiler accepts -fstack-protector-strong                             : yes 
Checking if compiler accepts -fstack-clash-protection                             : yes 
Checking linker accepts -Wl,-no-undefined                                         : yes 
Checking linker accepts ['-undefined', 'dynamic_lookup']                          : no 
Checking for program 'python3'                                                    : /nix/store/grz0f8gr880c1rff3fnxlll9bdiczy8z-python3-3.7.7/bin/python3 
Checking for program 'python'                                                     : /nix/store/grz0f8gr880c1rff3fnxlll9bdiczy8z-python3-3.7.7/bin/python3 
Checking for program 'python3'                                                    : /nix/store/grz0f8gr880c1rff3fnxlll9bdiczy8z-python3-3.7.7/bin/python3 
Checking for python version >= 3.5.0                                              : 3.7.7 
python-config                                                                     : /nix/store/grz0f8gr880c1rff3fnxlll9bdiczy8z-python3-3.7.7/bin/python3-config 
Asking python-config for pyembed '--cflags --libs --ldflags --embed' flags        : not found 
Asking python-config for pyembed '--cflags --libs --ldflags' flags                : yes 
Testing pyembed configuration                                                     : Could not build a python embedded interpreter 
Testing pyembed configuration                                                     : Could not build a python embedded interpreter 
The configuration failed
(complete log in /build/talloc-2.3.1/bin/config.log)
builder for '/nix/store/qixj974yxnjf0bwf95m2055pl4v9fvnk-talloc-2.3.1-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 1
error: build of '/nix/store/qixj974yxnjf0bwf95m2055pl4v9fvnk-talloc-2.3.1-armv7l-unknown-linux-gnueabihf.drv' failed
```
