From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Machine-dependent testing in NixOS
Date: Thu, 08 Sep 2016 21:01:12 +0000
Message-ID: <18344.c245739499@nixpkgs.nixlore.dev>
In-Reply-To: <18344@nixpkgs.nixlore.dev>
References: <18344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18344#issuecomment-245739499
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to come up with a sensible way to combine both proposed implementations once I've swapped out other stuff currently wandering around in my mind.

As for the open problems, I think those are non-issues right now because we currently don't even have a very good way to configure packages let alone even have tests depending on those specific options. Running tests for packages in systemd units should already be covered by the module-based tests and even if we still desire to do so we can still come up with a way to implement them based on [`pathsFromGraph`](https://github.com/NixOS/nixpkgs/blob/7b92f76948c1371aa3bd5d2c33955960a22dac26/pkgs/build-support/kernel/make-initrd.nix#L35-L37) or similar stuff.
