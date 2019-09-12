From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pefile: init at 2019.4.18
Date: Thu, 12 Sep 2019 04:50:02 +0000
Message-ID: <68424.rc323554608@nixpkgs.nixlore.dev>
In-Reply-To: <68424.patch.145d5a9b3427@nixpkgs.nixlore.dev>
References: <68424@nixpkgs.nixlore.dev> <68424.patch.145d5a9b3427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68424#discussion_r323554608
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pefile/default.nix b/pkgs/development/python-modules/pefile/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  # cannot import tests
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Multi-platform Python module to parse and work with Portable Executable (aka PE) files";
> +    homepage = "https://github.com/erocarrera/pefile";
> +    license = licenses.bsd2;

pefile uses the MIT license, this should be changed to `licenses.mit`
