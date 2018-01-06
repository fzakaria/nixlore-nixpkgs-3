From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireshark: explicitly disable the Qt build when building Gtk
Date: Sat, 06 Jan 2018 06:39:38 +0000
Message-ID: <33477.rc160019245@nixpkgs.nixlore.dev>
In-Reply-To: <33477.rc160017994@nixpkgs.nixlore.dev>
References: <33477@nixpkgs.nixlore.dev> <33477.rc160017994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33477#discussion_r160019245
X-GitHub-Login: orivej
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

That rule is pretty, but such duplication as this one is slightly easier to reason about both for the author of the change and for the readers. (Because it is local and it does not introduce any new names or functions.)
