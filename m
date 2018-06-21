From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] udisks slimming
Date: Thu, 21 Jun 2018 15:40:22 +0000
Message-ID: <42324.rc197182015@nixpkgs.nixlore.dev>
In-Reply-To: <42324@nixpkgs.nixlore.dev>
References: <42324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42324#discussion_r197182015
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libsepol/default.nix b/pkgs/os-specific/linux/libsepol/default.nix
> @@ -6,25 +6,31 @@ stdenv.mkDerivation rec {
>    se_release = "20170804";
>    se_url = "https://raw.githubusercontent.com/wiki/SELinuxProject/selinux/files/releases";
>  
> +  outputs = [ "bin" "out" "dev" "man" ];

It would be nice to split the `static` library (1.5M) out but I am not sure how to do it without breaking the pkgconfig use.
