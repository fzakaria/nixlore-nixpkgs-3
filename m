From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove PKG_CONFIG_PATH/PERL5LIB environment variables
Date: Tue, 23 Oct 2018 12:20:53 +0000
Message-ID: <38791.c432223497@nixpkgs.nixlore.dev>
In-Reply-To: <38791@nixpkgs.nixlore.dev>
References: <38791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38791#issuecomment-432223497
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The point is `nix-env -i perlPackages.LWP` and `environment.systemPackages = [ pkgs.perlPackages.LWP ]` should work and install the library for the user or system-wide.

For what it's worth, I don't think that these should work. Installing a Haskell library or an R package that way in Nix certainly *won't* work, and I don't see why it should be any different for Perl. The assumption that you can put a  random library into your profile and henceforth all other software know that it's there and uses it automatically is *false*. We should not encourage users to assume that this would work.
