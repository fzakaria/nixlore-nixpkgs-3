From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvfs: Fix-up paths to gio binary
Date: Fri, 02 Nov 2018 13:42:09 +0000
Message-ID: <48827.rc230376795@nixpkgs.nixlore.dev>
In-Reply-To: <48827.rc229485055@nixpkgs.nixlore.dev>
References: <48827@nixpkgs.nixlore.dev> <48827.rc229485055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48827#discussion_r230376795
X-GitHub-Login: clefru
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

@jtojnar see top of #48547
