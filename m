From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvfs: Fix-up paths to gio binary
Date: Fri, 02 Nov 2018 08:14:49 +0000
Message-ID: <48827.rc230296264@nixpkgs.nixlore.dev>
In-Reply-To: <48827.rc229485055@nixpkgs.nixlore.dev>
References: <48827@nixpkgs.nixlore.dev> <48827.rc229485055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48827#discussion_r230296264
X-GitHub-Login: 7c6f434c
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

No magic: `$replacement` is just a shell variable reference inside the script, and it is always a shell command (starting with `gio`)
