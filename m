From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Home directory for user root on Hydra/Linux seems to be /build
Date: Fri, 15 Sep 2017 23:36:02 +0000
Message-ID: <29443.c329926899@nixpkgs.nixlore.dev>
In-Reply-To: <29443@nixpkgs.nixlore.dev>
References: <29443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29443#issuecomment-329926899
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like I said, there is a different `/etc/passwd` in the sandbox: https://github.com/NixOS/nix/blob/master/src/libstore/build.cc#L1897

The build is run inside a chroot.
`sandboxBuildDir` == "/build" by default: https://github.com/NixOS/nix/blob/master/src/libstore/build.cc#L1900

This was introduced here in nixUnstable: https://github.com/NixOS/nix/commit/eba840c8a13b465ace90172ff76a0db2899ab11b
