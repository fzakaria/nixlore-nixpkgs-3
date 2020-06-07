From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] black: make available as application
Date: Sun, 07 Jun 2020 11:36:35 +0000
Message-ID: <86365.c640203798@nixpkgs.nixlore.dev>
In-Reply-To: <86365@nixpkgs.nixlore.dev>
References: <86365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86365#issuecomment-640203798
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I intend to revert this change. 

`python-packages.nix` is not just about providing importable modules, but it covers all packages that are meant for the development environment bound to a Python version. It's also why e.g. test runners are there (although granted, they typically provide importable modules as well, especially `pytest` nowadays).

Black is *always* used in a development environment. If you now create a dev env, and you use the top-level `black` as input that is going to be problematic. This is the motivation for the split between libraries *and* dev tools in one hand, and Python programs in the other.
