From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] arm-frc-linux-gnueabi-gcc: init at 4.9.4
Date: Wed, 11 Apr 2018 20:43:46 +0000
Message-ID: <24578.c380589408@nixpkgs.nixlore.dev>
In-Reply-To: <24578@nixpkgs.nixlore.dev>
References: <24578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24578#issuecomment-380589408
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer Yes, we can do it like `pkgsi686Linux` and `xbursttools`. See https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L20-L28 and the use of `nixpkgsFun` to recur. Also see https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L5640-L5665 for `xbursttools` and cross in particular. I was hoping to get rid of `nixpkgsFun` eventually, but I suppose the compat alias will only be temporary.
