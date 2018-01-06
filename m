From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireshark: explicitly disable the Qt build when building Gtk
Date: Sat, 06 Jan 2018 05:12:07 +0000
Message-ID: <33477.rc160017994@nixpkgs.nixlore.dev>
In-Reply-To: <33477.patch.969d61dd429b@nixpkgs.nixlore.dev>
References: <33477@nixpkgs.nixlore.dev> <33477.patch.969d61dd429b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33477#discussion_r160017994
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
> @@ -23,7 +23,8 @@ in stdenv.mkDerivation {
>      sha256 = "0bpiby916k3k8bm7q8b1dflva6zs0a4ircskrck0d538dfcrb50q";
>    };
>  
> -  cmakeFlags = optional withGtk "-DBUILD_wireshark_gtk=TRUE";
> +  cmakeFlags = (if withGtk then ["-DBUILD_wireshark_gtk=TRUE"] else ["-DBUILD_wireshark_gtk=OFF"]) ++
> +               (if withQt then ["-DBUILD_wireshark=TRUE"] else ["-DBUILD_wireshark=OFF"]);

It would probably be nicer to factor this out to a function, see for example

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/stxxl/default.nix#L6
