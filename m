From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix: cross-compilation adds native bash to the closure
Date: Wed, 04 Mar 2020 11:30:02 +0000
Message-ID: <81153.c594468518@nixpkgs.nixlore.dev>
In-Reply-To: <81153@nixpkgs.nixlore.dev>
References: <81153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81153#issuecomment-594468518
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I think we can close this now since #81317 was merged. 

The remaining build-platform deps of the runtime closure seem to be because the cross-compiling gcc puts its target (i.e. our host) platform binaries in its `out` output, so programs that are built with it and link against e.g. libstdc++ or libgcc_s dynamically are forced to depend on gcc and its closure. I think that should be a separate issue.
