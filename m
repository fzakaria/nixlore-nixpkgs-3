From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gccemacs packaging
Date: Mon, 27 Jul 2020 11:38:01 +0000
Message-ID: <87400.c664345048@nixpkgs.nixlore.dev>
In-Reply-To: <87400@nixpkgs.nixlore.dev>
References: <87400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87400#issuecomment-664345048
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few updates on this topic:
- General build infrastructure support for AOT compilation has been added to nixpkgs: https://github.com/NixOS/nixpkgs/pull/93716.
- Which means we're now AOT compiling if the native-comp branch is used.
- This support is used in the overlay packaging.
- A hydra jobset has been added for native packages.

@AndreaCorallo You may be especially interested to take a look at the Hydra jobset at https://hydra.nix-community.org/jobset/emacs-overlay/unstable-gcc-pkgs. It's probably the biggest test of native-comp that exists currently.
