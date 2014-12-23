From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils update to 2.23.2 breaks builds
Date: Tue, 23 Dec 2014 17:37:22 +0000
Message-ID: <909.c67977471@nixpkgs.nixlore.dev>
In-Reply-To: <909@nixpkgs.nixlore.dev>
References: <909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/909#issuecomment-67977471
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: there is 2.23.4 upstream version.

This error happens because `--as-needed` flag is turned on by default: http://www.bnikolic.co.uk/blog/gnu-ld-as-needed.html

We should also consider using `--no-undefined` and `--no-allow-shlib-undefined`, but expect builds to fail for packages relying on LD_LIBRARY_PATH set as a wrapper.
