From: "ludwigschwardt" <ludwigschwardt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fails to compile readline 6.3 on nixos-unstable
Date: Wed, 01 Nov 2017 09:02:07 +0000
Message-ID: <31022.c341041093@nixpkgs.nixlore.dev>
In-Reply-To: <31022@nixpkgs.nixlore.dev>
References: <31022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31022#issuecomment-341041093
X-GitHub-Login: ludwigschwardt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is your problem: `ne peut trouver -lncurses`. You need to install the ncurses package (via Nix?) in order to build the gnureadline extension module.

The `extra_objects` you refer to are not provided by the system but rather built by the gnureadline package itself in the `Building the readline library` step (which seems to have worked).
