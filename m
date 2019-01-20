From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.PyChromecast: 2.3.0 -> 2.4.0
Date: Sun, 20 Jan 2019 10:30:42 +0000
Message-ID: <54361.rc249272790@nixpkgs.nixlore.dev>
In-Reply-To: <54361.patch.fd43726ff6d8@nixpkgs.nixlore.dev>
References: <54361@nixpkgs.nixlore.dev> <54361.patch.fd43726ff6d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54361#discussion_r249272790
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pychromecast/default.nix b/pkgs/development/python-modules/pychromecast/default.nix
> @@ -1,19 +1,21 @@
> [...]
>      url    = "mirror://pypi/p/pychromecast/${name}.tar.gz";
> -    sha256 = "f385168e34d2ef47f976c8e41bad2f58f5ca004634c0ccb1a12623d8beb2fa38";
> +    sha256 = "0q012ghssk2xhm17v28sc2lv62vk7wd5p7zzdbgxk6kywfx8yvm2";
>    };
>  
> +  disabled = !isPy3k;
> +
>    propagatedBuildInputs = [ requests six zeroconf protobuf casttube ];

`six` is no longer required since https://github.com/balloob/pychromecast/commit/c15d23ee5d725eb5fb45dbbaa0593a9389c8ab38
