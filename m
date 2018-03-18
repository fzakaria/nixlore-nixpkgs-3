From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-system-tarball: allow alternate compression methods
Date: Sun, 18 Mar 2018 00:41:51 +0000
Message-ID: <37288.rc175274187@nixpkgs.nixlore.dev>
In-Reply-To: <37288.patch.3c9e579d1ebd@nixpkgs.nixlore.dev>
References: <37288@nixpkgs.nixlore.dev> <37288.patch.3c9e579d1ebd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37288#discussion_r175274187
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-system-tarball.sh b/nixos/lib/make-system-tarball.sh
> @@ -54,8 +53,8 @@ mkdir -p $out/tarball
>  
>  rm env-vars
>  
> -tar --sort=name --mtime='@1' --owner=0 --group=0 --numeric-owner -cvJf $out/tarball/$fileName.tar.xz * $extraArgs
> +time tar --sort=name --mtime='@1' --owner=0 --group=0 --numeric-owner -c * $extraArgs | $compression $compressorFlags > $out/tarball/$fileName.tar.${extension}

did you intend to leave time in here or was it just for testing?
