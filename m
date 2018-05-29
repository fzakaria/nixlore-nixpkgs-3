From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] pythonPackages.bcc-python: init at 0.5
Date: Tue, 29 May 2018 10:07:44 +0000
Message-ID: <41196.rc191370216@nixpkgs.nixlore.dev>
In-Reply-To: <41196.patch.e1d1d4ad9b6b@nixpkgs.nixlore.dev>
References: <41196@nixpkgs.nixlore.dev> <41196.patch.e1d1d4ad9b6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41196#discussion_r191370216
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bcc/default.nix b/pkgs/os-specific/linux/bcc/default.nix
> @@ -47,13 +58,17 @@ stdenv.mkDerivation rec {
>  
>      find $out/share/bcc/tools -type f -executable -print0 | \
>      while IFS= read -r -d ''$'\0' f; do
> -      pythonLibs="$out/lib/python2.7/site-packages:${pythonPackages.netaddr}/lib/${python.libPrefix}/site-packages"
> +      pythonLibs="${if pythonSupport then "$py" else "$out"}/lib/python2.7/site-packages:${pythonPackages.netaddr}/lib/${python.libPrefix}/site-packages"

use `${python.sitePackages}`
