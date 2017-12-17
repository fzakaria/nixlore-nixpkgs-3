From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pwntools: disable tests
Date: Sun, 17 Dec 2017 19:01:10 +0000
Message-ID: <32770.rc157376660@nixpkgs.nixlore.dev>
In-Reply-To: <32770.patch.56949d7e7526@nixpkgs.nixlore.dev>
References: <32770@nixpkgs.nixlore.dev> <32770.patch.56949d7e7526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32770#discussion_r157376660
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwntools/default.nix b/pkgs/development/python-modules/pwntools/default.nix
> @@ -17,6 +17,7 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [ Mako packaging pysocks pygments ROPGadget capstone paramiko pip psutil pyelftools pypandoc pyserial dateutil requests tox pandoc unicorn intervaltree ];
>  
>    disabled = isPy3k;
> +  doCheck = false;

Could you just add a comment here stating the archive doesn't include tests.
