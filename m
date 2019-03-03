From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dlib: improve AVX configuration
Date: Sun, 03 Mar 2019 14:33:28 +0000
Message-ID: <56786.c469028896@nixpkgs.nixlore.dev>
In-Reply-To: <56786@nixpkgs.nixlore.dev>
References: <56786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56786#issuecomment-469028896
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think it's worth bothering with a having an option, since one can use overrideAttrs to modify configureFlags.

I'd prefer an explicit option though: this problem seems to be fairly common (even Hydra builders are affected), if somebody experiences such a problem, he can simply turn on the build option without knowing about details like which CMake flag to set or how to add further flags to `setup.py` when building python packages with Nix. IMHO we are responsible for this as maintainers.
