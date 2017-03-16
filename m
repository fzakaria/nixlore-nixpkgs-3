From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackage.pycassa: init at 1.11.2
Date: Thu, 16 Mar 2017 18:25:09 +0000
Message-ID: <23920.rc106496039@nixpkgs.nixlore.dev>
In-Reply-To: <23920.patch.4f12c107c19f@nixpkgs.nixlore.dev>
References: <23920@nixpkgs.nixlore.dev> <23920.patch.4f12c107c19f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23920#discussion_r106496039
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycassa/default.nix b/pkgs/development/python-modules/pycassa/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildPythonPackage, fetchurl, thrift, isPy3k }:
> +
> +buildPythonPackage rec {
> +  version = "1.11.2";
> +  name = "pycassa-${version}";
> +  src = fetchurl {

I changed that to `fetchPypi`
