From: "yuriaisaka" <yuriaisaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pybind11: init at 2.2.2
Date: Fri, 16 Feb 2018 09:47:19 +0000
Message-ID: <35027.c366189015@nixpkgs.nixlore.dev>
In-Reply-To: <35027@nixpkgs.nixlore.dev>
References: <35027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35027#issuecomment-366189015
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I do think moving the include folder to `$out` should work just fine in the nix world.

But I thought (1) one would want to run upstream tests and also (2) have `.cmake`  files (`pybind11Config.cmake` etc.) installed.

For me the 2nd point is more important, and then I can (thanks to nix updating `CMAKE_PREFIX_PATH` properly) use/create CMake projects that use `pybind11` through `find_package(pybind11)`. I think it is useful when I have to communicate with people who are not using nix, but I'm happy to know if there's  better "nixy" way to achive that.
