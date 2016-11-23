From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to get latest grsecurity kernel on nixos-stable
Date: Wed, 23 Nov 2016 03:58:52 +0000
Message-ID: <20640.c262430375@nixpkgs.nixlore.dev>
In-Reply-To: <20640@nixpkgs.nixlore.dev>
References: <20640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20640#issuecomment-262430375
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To elaborate on setting `boot.kernelPackages`. The module was originally designed on the assumption that nixos could enforce that a kernel had certain configuration options enabled. That would allow a user to specify a custom grsec kernel so long as it satisfied certain configuration constraints. Turns out this feature is entirely advisory. Consequently, the grsec module on nixos-stable is broken in the sense that it accepts non-grsecurity kernel packages.
