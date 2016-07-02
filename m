From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: applications are affected by PYTHONPATH
Date: Sat, 02 Jul 2016 21:59:45 +0000
Message-ID: <16591.c230124010@nixpkgs.nixlore.dev>
In-Reply-To: <16591@nixpkgs.nixlore.dev>
References: <16591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16591#issuecomment-230124010
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/commit/def310df459f649a4ce2df8b7ba19aa8e4d5af58 I fixed a bug with setuptools that affected tox. Now you should be able to just `nix-env -i pythonPackages.tox`. However, at this point it still comes with a wrapper. In https://github.com/NixOS/nixpkgs/pull/16668 I took out the `PYTHONPATH` wrapper, although the `PYTHONHOME` wrapper remains.

Regarding your example with `nox`. You are aware of the `--pure` flag for `nix-shell`?
