From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python.pkgs.google_cloud_storage: propagate setuptools
Date: Wed, 16 Oct 2019 14:59:16 +0000
Message-ID: <70900.c542743973@nixpkgs.nixlore.dev>
In-Reply-To: <70900@nixpkgs.nixlore.dev>
References: <70900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70900#issuecomment-542743973
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could create a hook that greps on `pkg_resources` and verifies if `setuptools` is in `$out/nix-support/propagated-build-inputs`. Then we could run a single job with this hook added to `buildPython*`.
