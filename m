From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tox package broken
Date: Sun, 29 May 2016 07:53:40 +0000
Message-ID: <15224.c222347785@nixpkgs.nixlore.dev>
In-Reply-To: <15224@nixpkgs.nixlore.dev>
References: <15224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15224#issuecomment-222347785
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RonnyPfannschmidt you asked whether it is possible to create Python envs without setting `PYTHONPATH`, but e.g. using `pth` files. We used to have that until https://github.com/NixOS/nixpkgs/pull/11086/, if I remember correctly, with the `recursivePthLoader`. 

The recursivePthLoader [1] iterates over sys.path and adds directories specified in the pth files to the end of `PYTHONPATH`.  It's actually still there, only being used in `virtualenv`, although I don't see just yet how it is used there.

`virtualenv` does seem to work correctly with regards to `pip`. When I create a virtualenv it installs pip 7.1.2 and is being used. I think this is the behaviour we also want for `tox`, to use the `pip` that is installed in the virtualenv.

[1] https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/recursive-pth-loader/default.nix
