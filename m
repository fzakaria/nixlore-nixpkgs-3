From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to install virtualenvwrapper for Python 3.5
Date: Sun, 05 Jun 2016 09:35:50 +0000
Message-ID: <15973.c223802433@nixpkgs.nixlore.dev>
In-Reply-To: <15973@nixpkgs.nixlore.dev>
References: <15973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15973#issuecomment-223802433
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jluttine with Nix we don't have a global/user site-packages. Therefore, if you use `nix-shell`, and try a `pip install` a package it will complain because it cannot install anything in the store. Of course, you could install those packages elsewhere.

Now, you can create a virtualenv, and then use pip. However, packages that were included in your `nix-shell` will leak into your virtualenv. This can be considered both a bug and a feature :)
Some more details about this can be found in the https://github.com/NixOS/nixpkgs/issues/15224

Anyway, I will close this issue because it is simply not possible at this point to install virtualenvwrapper on Python 3.5 because of the currently defined dependencies. And as  @groxxda pointed out, 'officially' it is not supported either.
