From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add/Update python packages
Date: Sat, 20 Jul 2019 09:41:24 +0000
Message-ID: <64962.rc305574493@nixpkgs.nixlore.dev>
In-Reply-To: <64962@nixpkgs.nixlore.dev>
References: <64962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64962#discussion_r305574493
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/urllib3/default.nix b/pkgs/development/python-modules/urllib3/default.nix
> @@ -4,6 +4,8 @@
> 
>  buildPythonPackage rec {
>    pname = "urllib3";
> +  # XXX: snowflake-connector-python v1.8.5 depends on urllib3 1.21.1 >= version <1.25

This can be removed. Nearly the whole of python-packages.nix depends on this package through botocore/boto.
