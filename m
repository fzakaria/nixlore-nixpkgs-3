From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error description is printed 3 times during nixos-rebuild
Date: Sun, 08 Jul 2018 17:15:53 +0000
Message-ID: <16453.c403302200@nixpkgs.nixlore.dev>
In-Reply-To: <16453@nixpkgs.nixlore.dev>
References: <16453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16453#issuecomment-403302200
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was aware of 2 times, but not 3. As far as I know, if we fail to evaluate Nix, we still attempt to resume the NixOS compilation in order to avoid blocking users.

I guess the simplest way would be to explicitly mention that we fallback after a failed interpretation: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/tools/nixos-rebuild.sh#L280
