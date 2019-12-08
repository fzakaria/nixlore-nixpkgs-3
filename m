From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] home-assistant: Init packages needed for ZHA usage of zigpy deconz usb sticks
Date: Sun, 08 Dec 2019 00:33:30 +0000
Message-ID: <74723.rc355151879@nixpkgs.nixlore.dev>
In-Reply-To: <74723.patch.229c002c8c1f@nixpkgs.nixlore.dev>
References: <74723@nixpkgs.nixlore.dev> <74723.patch.229c002c8c1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74723#discussion_r355151879
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyserial-asyncio/default.nix b/pkgs/development/python-modules/pyserial-asyncio/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildPythonPackage, fetchPypi, isPy3k
> +, pyserial }:
> +
> +buildPythonPackage rec {
> +  pname = "pyserial-asyncio";
> +  version = "0.4";
> +
> +  disabled = !isPy3k; # Doesn't support python older than 3.4

python2 is EOL in 3 weeks, do they areally no support python3?

looks like they haven't had activity on the repo for over 18months....
