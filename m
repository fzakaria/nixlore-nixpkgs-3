From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noice: init at 0.6
Date: Mon, 03 Jul 2017 17:19:01 +0000
Message-ID: <27091.rc125331992@nixpkgs.nixlore.dev>
In-Reply-To: <27091.rc125326388@nixpkgs.nixlore.dev>
References: <27091@nixpkgs.nixlore.dev> <27091.rc125326388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27091#discussion_r125331992
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/noice/default.nix b/pkgs/applications/misc/noice/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchgit {
> +    url = "git://git.2f30.org/noice.git";
> +    rev = "refs/tags/v${version}";
> +    sha256 = "03rwglcy47fh6rb630vws10m95bxpcfv47nxrlws2li2ljam8prw";
> +  };
> +
> +  configFile = optionalString (conf!=null) (builtins.toFile "config.def.h" conf);
> +  preBuild = optionalString (conf!=null) "cp ${configFile} config.def.h";

I thought so too but somehow a lot of other packages are doing it the same way. Take [abduco](https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/pkgs/tools/misc/abduco/default.nix) or [st](https://github.com/NixOS/nixpkgs/blob/7d97051f7212a3d6c5e1209bdc8e6acef3bcfe18/pkgs/applications/misc/st/default.nix) for example. Any good reason for this?
