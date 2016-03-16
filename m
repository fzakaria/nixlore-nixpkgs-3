From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-x11: rewrite build
Date: Wed, 16 Mar 2016 10:19:15 +0000
Message-ID: <13950.c197248752@nixpkgs.nixlore.dev>
In-Reply-To: <13950@nixpkgs.nixlore.dev>
References: <13950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13950#issuecomment-197248752
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm concerned about the maintainability of a nearly 600-line build script, which is nearly quadruple the size of the previous builder.sh. Where does that increase come from?

GTK+3 is still not the default in Nixpkgs, so I don't think programs should use it if they can also use GTK+2, in order not to end up with multiple versions of GTK+3 in the system closure.

`pkgs/os-specific/linux/nvidia-x11` should use `callPackages` rather than relying on a `channel` argument.
