From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: add multiple dependencies
Date: Thu, 01 Mar 2018 07:59:16 +0000
Message-ID: <36108.rc171484037@nixpkgs.nixlore.dev>
In-Reply-To: <36108.patch.083ac5add309@nixpkgs.nixlore.dev>
References: <36108@nixpkgs.nixlore.dev> <36108.patch.083ac5add309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36108#discussion_r171484037
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ha-ffmpeg/default.nix b/pkgs/development/python-modules/ha-ffmpeg/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, buildPythonPackage, fetchPypi
> +, ffmpeg, async-timeout }:
> +
> +buildPythonPackage rec {
> +  pname = "ha-ffmpeg";
> +  version = "1.9";
> +

We should add `disabled = !isPy3k`: https://github.com/pvizeli/ha-ffmpeg/blob/master/setup.py#L26
