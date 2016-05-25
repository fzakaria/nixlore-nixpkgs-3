From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python35Packages.tornado fails to build
Date: Wed, 25 May 2016 05:45:30 +0000
Message-ID: <14634.c221478798@nixpkgs.nixlore.dev>
In-Reply-To: <14634@nixpkgs.nixlore.dev>
References: <14634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14634#issuecomment-221478798
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas If I understand correctly what is happening, `ioloop.py` does function correctly and imports `kqueue` or `epoll` based on what it detected.

The problem is the test runner (https://github.com/NixOS/nixpkgs/issues/14849). It tries to import all modules to determine whether is has tests, including the one with `kqueue` which thus will fail.

Do we support Nix on `BSD` systems? If not, I suggest we just remove `kqueue.py`.
