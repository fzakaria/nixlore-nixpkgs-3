From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv setup: disallow references to the build directory
Date: Thu, 22 Dec 2016 18:43:06 +0000
Message-ID: <21287.c268863458@nixpkgs.nixlore.dev>
In-Reply-To: <21287@nixpkgs.nixlore.dev>
References: <21287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21287#issuecomment-268863458
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a good idea but I'm not sure we can do it. Surely `/src/foo.cpp` is even better than `/tmp/nix-build-foo-1/src/foo.cpp` but this info is contained in a binary format -- not sure we can do something about it... Short of using mount namespaces to achieve constant path (`/build` for example) that is -- this will require changes to Nix but looks interesting.
