From: "brixen" <brixen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create a package for Rubinius.
Date: Sun, 14 Jul 2019 03:28:18 +0000
Message-ID: <64457.c511170038@nixpkgs.nixlore.dev>
In-Reply-To: <64457@nixpkgs.nixlore.dev>
References: <64457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64457#issuecomment-511170038
X-GitHub-Login: brixen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@manveru would it be possible to have the build succeed even if there are some spec failures? Would Nix accept the package in that case?

The issue is that some specs can be very sensitive to env issues, and if Rubinius builds and installs the pre-installed gems, it should be working fine.

Alternatively, we could use `configure` and `rake` directly right now instead of `build.sh` and avoid running the specs completely.
