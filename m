From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages: remove unmaintained graphite-related stuff
Date: Tue, 31 Jul 2018 13:27:44 +0000
Message-ID: <44246.c409220443@nixpkgs.nixlore.dev>
In-Reply-To: <44246@nixpkgs.nixlore.dev>
References: <44246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44246#issuecomment-409220443
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently using the graphite module (with web and carbon enabled) in pretty much all our production machines. So I would be sad to see this go.

IIUC the problem is that the code is not consistent with the rest of `python-packages.nix` and the packages are not up to date with the latest graphite release. Can't we at first just move the packages to subdirs of `pkgs/development/python-modules`. Then maybe I can spent some time upgrading the packages.

If it has to go the more responsible thing to do would be to deprecate this in 18.09 and then remove it in 19.03.
