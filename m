From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dpath: init at 1.4.2
Date: Sun, 07 Oct 2018 15:29:08 +0000
Message-ID: <47887.rc223217634@nixpkgs.nixlore.dev>
In-Reply-To: <47887.patch.09ade5d28135@nixpkgs.nixlore.dev>
References: <47887@nixpkgs.nixlore.dev> <47887.patch.09ade5d28135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47887#discussion_r223217634
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dpath/default.nix b/pkgs/development/python-modules/dpath/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/akesterson/dpath-python;
> +    license = licenses.mit;
> +    description = "A python library for accessing and searching dictionaries via /slashed/paths ala xpath";
> +
> +    maintainers = maintainers.mmlb;

It looks like the meta eval is failing CI; `license` and `maintainers` are list types, since there can be mulitple in a package.  Also, let's delete the blank line on line 23.

Otherwise LGTM.
