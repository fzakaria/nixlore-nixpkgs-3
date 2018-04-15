From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iputils: enable rarpd
Date: Sun, 15 Apr 2018 14:50:18 +0000
Message-ID: <38956.rc181585636@nixpkgs.nixlore.dev>
In-Reply-To: <38956.patch.2331332459a4@nixpkgs.nixlore.dev>
References: <38956@nixpkgs.nixlore.dev> <38956.patch.2331332459a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38956#discussion_r181585636
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iputils/default.nix b/pkgs/os-specific/linux/iputils/default.nix
> @@ -35,20 +35,21 @@ stdenv.mkDerivation rec {
>    installPhase =
>      ''
>        mkdir -p $out/bin
> -      cp -p ping tracepath clockdiff arping rdisc $out/bin/
> +      cp -p ping tracepath clockdiff arping rdisc rarpd ninfod/ninfod $out/bin/

The 3 lines below should be deleted in this case, because `ninfod` is added here.
