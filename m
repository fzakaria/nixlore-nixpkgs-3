From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Orca: init 3.26.0
Date: Wed, 20 Dec 2017 18:12:23 +0000
Message-ID: <32866.c353140648@nixpkgs.nixlore.dev>
In-Reply-To: <32866@nixpkgs.nixlore.dev>
References: <32866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32866#issuecomment-353140648
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`meta` attributes are not used during build and since Nix is lazy, they are not checked. Orivej [recommends](https://github.com/NixOS/nixpkgs/commit/a9d212fea4d6631052d143d7151cacad909beabe#commitcomment-26368327) `nix-env -f . -qa --meta --xml --drv-path >/dev/null` for checking the metadata but I find `nix-build nixos/release.nix` slightly easier to remember.
