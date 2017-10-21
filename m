From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Python: indicate whether a derivation provides a Python module
Date: Sat, 21 Oct 2017 09:38:20 +0000
Message-ID: <30606.c338378778@nixpkgs.nixlore.dev>
In-Reply-To: <30606@nixpkgs.nixlore.dev>
References: <30606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30606#issuecomment-338378778
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  It fixed the problem for me

Good to hear. 

> couldn't buildInputs identify python packages via checking for isPython in the atttSet ?

Yes and no. Currently the Python interpreter comes with a setup hook which adds the site-packages folders to `PYTHONPATH`. The issue is that it does not distinguish between interpreter versions.

I would prefer to do most of this in Nix instead of through a  setup hook. In case of our `buildPythonPackage` function and `python.buildEnv` we can do that easily. But in case of `stdenv.mkDerivation` we cannot.
