From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv for nix-shell is broken on master
Date: Wed, 19 Jul 2017 12:21:50 +0000
Message-ID: <27493.c316368381@nixpkgs.nixlore.dev>
In-Reply-To: <27493@nixpkgs.nixlore.dev>
References: <27493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27493#issuecomment-316368381
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround: `nix-env -iA nixpkgs.bashInteractive` OR ` NIX_BUILD_SHELL=$(nix-build -A bash '<nixpkgs>')/bin/bash nix-shell -p jq --run "jq"`
