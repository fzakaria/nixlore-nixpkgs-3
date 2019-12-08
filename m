From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] home-assistant: Init packages needed for ZHA usage of zigpy deconz usb sticks
Date: Sun, 08 Dec 2019 05:53:42 +0000
Message-ID: <74723.rc355162169@nixpkgs.nixlore.dev>
In-Reply-To: <74723.rc355151879@nixpkgs.nixlore.dev>
References: <74723@nixpkgs.nixlore.dev> <74723.rc355151879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74723#discussion_r355162169
X-GitHub-Login: etu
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

@jonringer That's not what this line implies though? The code say that it's disabled if it's not python 3, i.e. python2 doesn't work at all. Also they state somewhere (I don't remember where I read it because it was 8 days ago that I created the PR) that they require python 3.4 or newer (which the comment states).
