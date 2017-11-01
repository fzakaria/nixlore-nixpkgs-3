From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: strip embedded file name
Date: Wed, 01 Nov 2017 18:00:19 +0000
Message-ID: <31080.c341188540@nixpkgs.nixlore.dev>
In-Reply-To: <31080@nixpkgs.nixlore.dev>
References: <31080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31080#issuecomment-341188540
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is more of reproducibility. Hydra-built packages and locally-built should result into same derivation. .pyc files from Hydra contain /build... references, .pyc files locally contain /tmp/nix-build-... references.

I believe this is because Hydra use Nix 1.12 (unstable) which builds in "/build", whereas Nix 1.11 builds in "/tmp/nix-build-*".
