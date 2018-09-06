From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptsetup: revert last update
Date: Thu, 06 Sep 2018 15:13:19 +0000
Message-ID: <46151.rc215665115@nixpkgs.nixlore.dev>
In-Reply-To: <46151.rc215642536@nixpkgs.nixlore.dev>
References: <46151@nixpkgs.nixlore.dev> <46151.rc215642536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46151#discussion_r215665115
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cryptsetup/default.nix b/pkgs/os-specific/linux/cryptsetup/default.nix
> @@ -38,6 +38,8 @@ stdenv.mkDerivation rec {
>    buildInputs = [ lvm2 json_c openssl libuuid popt ]
>      ++ stdenv.lib.optional enablePython python2;
>  
> +  doCheck = true;

Is this with or without sandbox? The latest cryptsetup also checks block devices for other filesystems and prevent corruption that way. That's means I would also feel uneasy to not having this safety feature.
