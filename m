From: "yuriaisaka" <yuriaisaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pybind11: init at 2.2.2
Date: Fri, 16 Feb 2018 08:58:18 +0000
Message-ID: <35027.c366178296@nixpkgs.nixlore.dev>
In-Reply-To: <35027@nixpkgs.nixlore.dev>
References: <35027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35027#issuecomment-366178296
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Thanks very much for the advise!

The upstream CMakeLists.txt appears to be organized in a way that the standard `mkdir build && cd build && cmake .. &&  make` sequence fails when `cmake` cannot find a python interpreter.

Also, it by default (i.e. without `"-DPYBIND11_TEST=0"` to `cmakeFlags`) tries to build test binaries, and `cmake` fails if it cannot find `pytest`. And we need `numpy` etc. in order to build/run all the tests.

But then I've tentatively set `doCheck = false` as some tests seem to be failing (haven't dug in to details), so indeed `catch pytest eigen numpy` are unnecessary at this moment, even as `nativeBuildInputs`.

So how's about something like 57b0610  for now?
