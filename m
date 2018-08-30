From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildbot: use python3Packages
Date: Thu, 30 Aug 2018 15:30:26 +0000
Message-ID: <45789.c417361992@nixpkgs.nixlore.dev>
In-Reply-To: <45789@nixpkgs.nixlore.dev>
References: <45789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45789#issuecomment-417361992
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been running buildbot using Python 3 for nearly a year (see: https://github.com/lopsided98/nixpkgs/compare/7db611f2af869bac6e31ba814a5593c52d54ec19...8853014ef965eee7d0ea0223a7b6c3292e2a4b89), but I never submitted the code upstream because I couldn't get tests to pass and also I wrote it when I wasn't very experienced with Nix and never got around to cleaning it up.

Yesterday I submitted #45763, which updates sphinx-jinja and adds Python 3 support (mostly the same as your commit).

I also updated tempita to use a fork that fixes the tests with Python 3 (see #39692), because tempita is seemingly abandoned. This fork is also used by the official Arch Linux package.

Switching to Python 3 has the potential to break deployments because buildbot's configuration files are written in Python. That was why I tried to make the Python version configurable.
