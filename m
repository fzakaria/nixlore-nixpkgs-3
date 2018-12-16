From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] tree-wide: nixos: /var/run -> /run
Date: Sun, 16 Dec 2018 14:52:26 +0000
Message-ID: <51918.rc241983664@nixpkgs.nixlore.dev>
In-Reply-To: <51918@nixpkgs.nixlore.dev>
References: <51918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51918#discussion_r241983664
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
> @@ -39,8 +39,6 @@ stdenv.mkDerivation rec {
>  
>      substituteInPlace $out/share/teamviewer/tv_bin/script/tvw_aux \
>        --replace '/lib64/ld-linux-x86-64.so.2' '${glibc.out}/lib/ld-linux-x86-64.so.2'
> -    substituteInPlace $out/share/teamviewer/tv_bin/script/tvw_config \
> -      --replace '/var/run/' '/run/'

That should probably be kept
