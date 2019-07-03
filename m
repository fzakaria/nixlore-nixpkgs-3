From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: set secure_path with root-installed software only
Date: Wed, 03 Jul 2019 13:06:43 +0000
Message-ID: <64209.c508085036@nixpkgs.nixlore.dev>
In-Reply-To: <64209@nixpkgs.nixlore.dev>
References: <64209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64209#issuecomment-508085036
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not a bad workaround, though:

My feeling is that `sudo nix-shell -p ...` would be preferable over `nix-shell -p ... --run '...'` is preferable anyway as in the former case the entire environment is being set up as the privileged user and the latter is possibly being influenced by `~/.config/nixpkgs` and other user-specific configuration.
