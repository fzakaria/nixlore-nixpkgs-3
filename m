From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pharo: 5.0 -> 6.0
Date: Wed, 28 Jun 2017 14:20:57 +0000
Message-ID: <26924.rc124554125@nixpkgs.nixlore.dev>
In-Reply-To: <26924.patch.2b3dcfab041e@nixpkgs.nixlore.dev>
References: <26924@nixpkgs.nixlore.dev> <26924.patch.2b3dcfab041e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26924#discussion_r124554125
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/pharo/vm/build-vm.nix b/pkgs/development/pharo/vm/build-vm.nix
> @@ -1,76 +1,103 @@
> [...]
> +  '';
> 
> -    exec $prefix/lib/$name/pharo-vm "\$@"
> -    EOF
> +  # Note: --with-vmcfg configure option is broken so copy plugin specs to ./
> +  preConfigure = ''
> +    cd opensmalltalk-vm
> +    cp build.${flavor}/pharo.cog.spur/plugins.{ext,int} .

Quote ${flavor}, even though it now isn't needed.
