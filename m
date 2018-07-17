From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.7 fails to build on darwin
Date: Tue, 17 Jul 2018 17:30:57 +0000
Message-ID: <43619.c405662978@nixpkgs.nixlore.dev>
In-Reply-To: <43619@nixpkgs.nixlore.dev>
References: <43619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43619#issuecomment-405662978
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See the following link. There are basically several types of names. 
https://nixos.org/nixpkgs/manual/#sec-package-naming

It is recommended to always use the attribute names. In this case, the non-attribute name is the same for Python 3.4, 3.5, 3.6 and 3.7 and so it seems to pick 3.7.

We use the attribute names everywhere through the package set, and there, `python3` points to `python36`, which we consider currently the latest stable Python 3. In some time, likely after `nixos-18.09` we will make it point to `python37`. In any case, if you want Python 3.7, you can install it with `nix-env -iA python37`.
