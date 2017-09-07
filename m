From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libredirect on non-NixOS
Date: Thu, 07 Sep 2017 13:23:50 +0000
Message-ID: <29064.c327797796@nixpkgs.nixlore.dev>
In-Reply-To: <29064@nixpkgs.nixlore.dev>
References: <29064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29064#issuecomment-327797796
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I mean't NixOS own libredirect simple proxy https://github.com/NixOS/nixpkgs/tree/master/pkgs/build-support/libredirect
And here is how we use it https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/enpass/default.nix#L87
Is it possible to allow glibc from nixpkgs to read an additional environment variable to LD_PRELOAD, say LD_NIX_PRELOAD (just to add, we already read /etc/ld-nix-preload.so https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/glibc/dont-use-system-ld-so-preload.patch), so dynamic loader of host system will not suffer from our packages?
