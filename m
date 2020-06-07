From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] black: make available as application
Date: Sun, 07 Jun 2020 15:04:59 +0000
Message-ID: <86365.c640232568@nixpkgs.nixlore.dev>
In-Reply-To: <86365@nixpkgs.nixlore.dev>
References: <86365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86365#issuecomment-640232568
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In principle a build of black can also operate on other Python versions using a flag, but you need to pass that flag then.

Poetry is a bit more complicated. The poetry back-end (build-system) should be in `python-packages.nix`, but the tool not necessarily, because it is used from the outside to operate on environments. Note also that `poetry` is maintained using `poetry2nix`, so its entirely independent from `python-packages.nix`.
