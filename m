From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ifconfig-parser and jc: init
Date: Sat, 15 Feb 2020 12:13:20 +0000
Message-ID: <79452.rc379828026@nixpkgs.nixlore.dev>
In-Reply-To: <79452.rc379640170@nixpkgs.nixlore.dev>
References: <79452@nixpkgs.nixlore.dev> <79452.rc379640170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79452#discussion_r379828026
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jc/default.nix b/pkgs/development/python-modules/jc/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, buildPythonPackage, fetchPypi,
> +  ruamel_yaml, ifconfig-parser, xmltodict }:
> +
> +buildPythonPackage rec {
> +  pname = "jc";
> +  version = "1.7.2";

It builds just fine with python 3 on my machine. The derivation is also completely different, here it is: https://send.firefox.com/download/c7c109191ab3e88a/#YQbpYFcEJA7nNfiACpYorg.

I'm on a normal NixOS with sandboxing enabled, you? Also, there's a warning on top of your log about the sandbox, are you sure it's enabled?


The auto-generated wrapper script also runs it with `/nix/store/g20g00saxyssz0ka1xcmcm31bfq6iq31-python3-3.7.6/bin/python3.7`.
