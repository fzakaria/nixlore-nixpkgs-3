From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] salt: 2017.7.2 -> 2017.7.4, fix msgpack dependency
Date: Tue, 27 Feb 2018 19:27:20 +0000
Message-ID: <35891.rc171038946@nixpkgs.nixlore.dev>
In-Reply-To: <35891.patch.e797e0091356@nixpkgs.nixlore.dev>
References: <35891@nixpkgs.nixlore.dev> <35891.patch.e797e0091356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35891#discussion_r171038946
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/salt/default.nix b/pkgs/tools/admin/salt/default.nix
> @@ -8,19 +8,19 @@
>  
>  python2Packages.buildPythonApplication rec {
>    pname = "salt";
> -  version = "2017.7.2";
> +  version = "2017.7.3";
>    name = "${pname}-${version}";

Please remove `name`, it is not needed for `buildPython*`
