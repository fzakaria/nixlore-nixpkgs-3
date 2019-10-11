From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pwntools: init at unstable-2019-10-09
Date: Fri, 11 Oct 2019 18:46:33 +0000
Message-ID: <70982.rc334127826@nixpkgs.nixlore.dev>
In-Reply-To: <70982.rc334096062@nixpkgs.nixlore.dev>
References: <70982@nixpkgs.nixlore.dev> <70982.rc334096062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70982#discussion_r334127826
X-GitHub-Login: Pamplemousse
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

*c.f.* [powtools/TESTING.md#test-suite](https://github.com/Gallopsled/pwntools/blob/dev3/TESTING.md#test-suite)

They say they have unit tests, but still require a complete environment (with user creation) to run the tests...
Smells like heavy integration tests.
