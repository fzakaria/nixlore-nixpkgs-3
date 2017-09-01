From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network-manager-l2tp: 1.2.4 -> 1.2.8
Date: Fri, 01 Sep 2017 19:13:50 +0000
Message-ID: <28546.rc136646963@nixpkgs.nixlore.dev>
In-Reply-To: <28546.rc135209690@nixpkgs.nixlore.dev>
References: <28546@nixpkgs.nixlore.dev> <28546.rc135209690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28546#discussion_r136646963
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/l2tp.nix b/pkgs/tools/networking/network-manager/l2tp.nix
> @@ -5,13 +5,13 @@
> [...]
> +  version = "1.2.8";
>  
>    src = fetchFromGitHub {
>      owner  = "nm-l2tp";
>      repo   = "network-manager-l2tp";
>      rev    = "${version}";
> -    sha256 = "1mvn0z1vl4j9drl3dsw2dv0pppqvj29d2m07487dzzi8cbxrqj36";
> +    sha256 = "ca39414a0282a2f3457df952bc2a5b386c21b4bd21582bbc6c48dadd5fb5dfff";

@ilpianista `fetchFromGitHub` derives the checksum from the archive contents, not the archive itself. You could try e..g, `nix-prefetch-url --unpack https://github.com/nm-l2tp/network-manager-l2tp/archive/$version.tar.gz`.
