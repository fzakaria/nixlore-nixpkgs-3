From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide correct instructions how to upgrade Nix without nixpkgs.
Date: Wed, 10 Aug 2016 14:03:03 +0000
Message-ID: <17631.c238876210@nixpkgs.nixlore.dev>
In-Reply-To: <17631@nixpkgs.nixlore.dev>
References: <17631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17631#issuecomment-238876210
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to duplicate these paths in `nixos-install.sh`: https://github.com/NixOS/nixpkgs/blob/582313bafef4c81cb6df2dcf2ece4757eb5c8082/nixos/modules/installer/tools/nixos-rebuild.sh#L257

Also would be better to figure out a way to automate that, like `nix-env -i $(curl -L -H "Accept: application/json" 'http://hydra.nixos.org/job/nixpkgs/trunk/nixStable.x86_64-linux/latest' | some magic here)` (possibly by enhancing Hydra to also give some easily shell-parseable output)
