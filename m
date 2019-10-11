From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pwntools: init at unstable-2019-10-09
Date: Fri, 11 Oct 2019 19:57:14 +0000
Message-ID: <70982.rc334152494@nixpkgs.nixlore.dev>
In-Reply-To: <70982.rc334096062@nixpkgs.nixlore.dev>
References: <70982@nixpkgs.nixlore.dev> <70982.rc334096062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70982#discussion_r334152494
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwntools/python3.nix b/pkgs/development/python-modules/pwntools/python3.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "130qar90i0vl3s1yqahf3m31mlsmbgj1lnqhdmncwyzhjzbp0x33";
> +  };
> +
> +  propagatedBuildInputs = [
> +		Mako packaging pysocks pygments ROPGadget capstone paramiko pip psutil pyelftools pyserial dateutil requests sortedcontainers tox unicorn intervaltree
> +	];
> +
> +  doCheck = false; # no unit tests for the package

it's an integration test, we don't want to do that for every package,
