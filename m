From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pharo: 5.0 -> 6.0
Date: Fri, 30 Jun 2017 08:27:46 +0000
Message-ID: <26924.rc124988347@nixpkgs.nixlore.dev>
In-Reply-To: <26924.rc124553460@nixpkgs.nixlore.dev>
References: <26924@nixpkgs.nixlore.dev> <26924.rc124553460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26924#discussion_r124988347
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/pharo/vm/build-vm.nix b/pkgs/development/pharo/vm/build-vm.nix
> @@ -1,76 +1,103 @@
> [...]
>  
> -  # Building
> -  preConfigure = ''
> -    cd build/
> +  # Regenerate the configure script.
> +  # Unnecessary? But the build breaks without this.
> +  autoreconfPhase = ''
> +    (cd opensmalltalk-vm/platforms/unix/config && make)

The subshell was there to isolate the change of directory. I switched from `(cd x && foo)` to `pushd x; foo; popd` style which is hopefully less controversial.
