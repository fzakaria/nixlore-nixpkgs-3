From: "yuriaisaka" <yuriaisaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pybind11: init at 2.2.2
Date: Fri, 16 Feb 2018 11:33:12 +0000
Message-ID: <35027.c366212544@nixpkgs.nixlore.dev>
In-Reply-To: <35027@nixpkgs.nixlore.dev>
References: <35027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35027#issuecomment-366212544
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, I do think moving the include folder to $out should work just fine in the nix world.

Sorry, I think my statement above was wrong.

`pybind11` can be used in two ways: as a tool to embed python runtime to C++, and as a tool to write python modules using C++.  The easiest way to achieve the latter is to use the CMake function `pybind11_add_module()` provided by `pybind11`, so I guess in this case,

> (2) have .cmake files (pybind11Config.cmake etc.) installed.

is a bit more important than being nice to the world outside nix..
