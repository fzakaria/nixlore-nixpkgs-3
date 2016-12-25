From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.voltron: init at 0.1.7
Date: Sun, 25 Dec 2016 07:37:39 +0000
Message-ID: <21398.c269113153@nixpkgs.nixlore.dev>
In-Reply-To: <21398@nixpkgs.nixlore.dev>
References: <21398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21398#issuecomment-269113153
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @psychomario. This looks good. 

> Note that for testing purposes I had to recompile my gdb to use the full version of python27 due to the curses library not being there. This is likely due to my own stupidity.

Nowadays all Python interpreters in Nixpkgs come with `curses` by default.

> Python27, Python3{3,4,5,6} all compile, fully tested with Python27. 

Good! Did you also check whether the tests are actually run? After building and "installing" a test runner is automatically run. The default runner doesn't always detect tests, and if that's the case the `checkPhase` should be fixed.
