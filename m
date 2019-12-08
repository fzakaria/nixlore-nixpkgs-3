From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] home-assistant: Init packages needed for ZHA usage of zigpy deconz usb sticks
Date: Sun, 08 Dec 2019 07:37:50 +0000
Message-ID: <74723.rc355166178@nixpkgs.nixlore.dev>
In-Reply-To: <74723.rc355151879@nixpkgs.nixlore.dev>
References: <74723@nixpkgs.nixlore.dev> <74723.rc355151879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74723#discussion_r355166178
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

i read this too quickly, my bad
