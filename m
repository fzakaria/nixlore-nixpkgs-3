From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pwntools: init at unstable-2019-10-09
Date: Mon, 14 Oct 2019 17:05:21 +0000
Message-ID: <70982.rc334577592@nixpkgs.nixlore.dev>
In-Reply-To: <70982.rc334096459@nixpkgs.nixlore.dev>
References: <70982@nixpkgs.nixlore.dev> <70982.rc334096459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70982#discussion_r334577592
X-GitHub-Login: Pamplemousse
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

Although I understand your point, I don't think it's worth spending time going through these dependencies to update their `nixpkgs` counterpart.

Doing that upfront is tedious, and IMHO don't bring a lot of value.

Indeed, if a dependency needs to be updated for `pwntools` to work, it should be enforced in their `setup.py`, telling us which dependency to update for a new version to build in `nixpkgs`.
