From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add the python package 'us' and update 'jellyfish'
Date: Tue, 02 Jan 2018 17:07:39 +0000
Message-ID: <33334.rc159269528@nixpkgs.nixlore.dev>
In-Reply-To: <33334.rc159267523@nixpkgs.nixlore.dev>
References: <33334@nixpkgs.nixlore.dev> <33334.rc159267523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33334#discussion_r159269528
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/us/default.nix b/pkgs/development/python-modules/us/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, jellyfish
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "us";
> +  version = "1.0.0";
> +  name = "${pname}-${version}";
> +  doCheck = !stdenv.isDarwin;

I think I just copied an existing derivation - I will remove
