From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: Removed unneeded dependencies, update Lua to 5.3
Date: Mon, 01 May 2017 12:45:39 +0000
Message-ID: <25133.c298328264@nixpkgs.nixlore.dev>
In-Reply-To: <25133@nixpkgs.nixlore.dev>
References: <25133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25133#issuecomment-298328264
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really clear-cut: when some dependency of a library is needed to build anything dependent on that library, the dependency is usually added to `propagatedBuildInputs` and doesn't need explicit passing (but mistakes happen). If CMake builds require discoverability of a dependency and its library files but Autotools don't, it is most likely that CMake-using packages will just get an extra build input.
