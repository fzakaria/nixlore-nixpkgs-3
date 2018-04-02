From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] react-native-debugger: init at 0.7.18
Date: Mon, 02 Apr 2018 11:26:42 +0000
Message-ID: <38327.rc178528295@nixpkgs.nixlore.dev>
In-Reply-To: <38327.patch.767f4fec1e4e@nixpkgs.nixlore.dev>
References: <38327@nixpkgs.nixlore.dev> <38327.patch.767f4fec1e4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38327#discussion_r178528295
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/react-native-debugger/default.nix b/pkgs/development/tools/react-native-debugger/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  buildCommand = ''
> +    shopt -s extglob
> +    mkdir -p $out
> +    unzip $src -d $out
> +
> +    mkdir $out/{lib,bin,share}
> +    mv $out/lib{node,ffmpeg}.so $out/lib

Looks like the tarball bundles libnode.so and libffmpeg.so as binaries. Shoulnd't we use nixpkgs versions instead?
