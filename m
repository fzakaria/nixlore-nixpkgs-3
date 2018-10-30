From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvfs: Fix-up paths to gio binary
Date: Tue, 30 Oct 2018 21:02:39 +0000
Message-ID: <48827.rc229485055@nixpkgs.nixlore.dev>
In-Reply-To: <48827.patch.c00f5672d7ba@nixpkgs.nixlore.dev>
References: <48827@nixpkgs.nixlore.dev> <48827.patch.c00f5672d7ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48827#discussion_r229485055
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gvfs/default.nix b/pkgs/development/libraries/gvfs/default.nix
> @@ -82,6 +82,9 @@ stdenv.mkDerivation rec {
>    doInstallCheck = doCheck;
>  
>    preFixup = ''
> +    for f in $out/bin/*; do
> +       substituteInPlace $f --replace 'exec $replacement' 'exec ${glib.dev}/bin/$replacement'

How does replacing `$replacement` work?
