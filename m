From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: init at 0.2
Date: Sun, 29 Dec 2019 23:09:07 +0000
Message-ID: <76185.rc361877915@nixpkgs.nixlore.dev>
In-Reply-To: <76185.rc361368552@nixpkgs.nixlore.dev>
References: <76185@nixpkgs.nixlore.dev> <76185.rc361368552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76185#discussion_r361877915
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xow/default.nix b/pkgs/misc/drivers/xow/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "medusalix";
> +    repo = "xow";
> +    rev = "v${version}";
> +    sha256 = "03ajal91xi52svzy621aa4jcdf0vj4pqd52kljam0wryrlmcpbr3";
> +  };
> +
> +  makeFlags = "BUILD=RELEASE";

Hello. The main issue is that the `install` target is, by convention, supposed to install things, not reconfigure the init system or start the installed software. As such it is at odds with the [principle of least astonishment](https://en.wikipedia.org/wiki/Principle_of_least_astonishment).

Another issue is that most modern Linux distributions actually build and install packages in sandboxed environment (chroot), often locked out so it might not even be able to call `systemctl`. And then they take a snapshot of the created directory tree and ship it as a tarball to users. The user’s package manager will install the package by just extracting the archive over the file system (possibly running some distribution specific hooks), so the service would not be started for the user anyway.
