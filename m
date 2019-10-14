From: "kristoff3r" <kristoff3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pwntools: init at unstable-2019-10-09
Date: Mon, 14 Oct 2019 08:34:01 +0000
Message-ID: <70982.rc334372730@nixpkgs.nixlore.dev>
In-Reply-To: <70982.rc334096459@nixpkgs.nixlore.dev>
References: <70982@nixpkgs.nixlore.dev> <70982.rc334096459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70982#discussion_r334372730
X-GitHub-Login: kristoff3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwntools/python3.nix b/pkgs/development/python-modules/pwntools/python3.nix
> @@ -0,0 +1,32 @@
> [...]
> +    owner = "Gallopsled";
> +    repo = "${pname}";
> +    rev = "${version}";
> +    sha256 = "130qar90i0vl3s1yqahf3m31mlsmbgj1lnqhdmncwyzhjzbp0x33";
> +  };
> +
> +  propagatedBuildInputs = [
> +		Mako packaging pysocks pygments ROPGadget capstone paramiko pip psutil pyelftools pyserial dateutil requests sortedcontainers tox unicorn intervaltree

Pwntools assumes a normal Ubuntu/Debian-like setup, so afaik the dependencies aren't really looked at much except when they don't work.

Some of those packages are only in nixpkgs because they are used as dependencies for pwntools, so it might be worthwhile going through and updating them as well.
