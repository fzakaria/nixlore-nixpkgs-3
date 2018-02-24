From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hwdb fails to build during nixos-rebuild on 17.09 channel
Date: Sat, 24 Feb 2018 02:04:46 +0000
Message-ID: <35020.c368188684@nixpkgs.nixlore.dev>
In-Reply-To: <35020@nixpkgs.nixlore.dev>
References: <35020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35020#issuecomment-368188684
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, there seems to be some corruption going on, but `nix-store --repair-path` didn't work until I disabled the `nix.autoOptimiseStore` option. Maybe it links without checking the content of the .links location?

Now it works though and I hope verifying the whole store works correctly without auto-optimization.
