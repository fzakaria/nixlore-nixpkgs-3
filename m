From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pass: correctness issues
Date: Sun, 26 Feb 2017 19:54:00 +0000
Message-ID: <23223.c282582032@nixpkgs.nixlore.dev>
In-Reply-To: <23223@nixpkgs.nixlore.dev>
References: <23223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23223#issuecomment-282582032
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`PREFIX=$(out)` or the equivalent in other buildsystems is what we use for all packages. `$out` will refer to the package path `/nix/store/<hash>-<packagename>-<version>`. Unlike other package manager, which files install to a temporary location,  nix installs it directly to the nix store.
