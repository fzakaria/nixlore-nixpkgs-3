From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnuradio: [3.7.10.1->3.7.11] [Enable Darwin support]
Date: Tue, 30 May 2017 00:32:05 +0000
Message-ID: <26144.c304748267@nixpkgs.nixlore.dev>
In-Reply-To: <26144@nixpkgs.nixlore.dev>
References: <26144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26144#issuecomment-304748267
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 Test 166 seems to be one of a handful which intermittently fail due to generating (and capturing) large amounts of data. I can compile a list of these as we may want to disable them to prevent spurious failures. 

~~Regarding 196, that is what the `install_name_tool` line in the postBuild is for, as CMake isn't properly linking the qwt libs on Darwin, despite finding the correct file (placing a relative path instead of a full path to the nix store library file). I'm not sure if you still have the log from it laying around, but I've had it fail due to a segfault as a result of python2 and qwt4, where qwt4 uses an impure CoreFoundation framework. (which was fixed by DYLD_FRAMEWORK_PATH)~~ see next comment

notes:
~~- it may be beneficial to resolve the qwt linking errors with a patch. gnuradio-3.8 is in the works (introduces many breaking changes), I can check if they fixed it~~
- is there a way to wrap the binaries with a specific python interpreter, but using build-output python libraries? (to avoid use of PYTHONPATH)
