From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: 0.13.0 -> 0.14.0
Date: Fri, 16 Sep 2016 10:48:18 +0000
Message-ID: <18656.rc79146099@nixpkgs.nixlore.dev>
In-Reply-To: <18656.patch.d78e68b1a45d@nixpkgs.nixlore.dev>
References: <18656@nixpkgs.nixlore.dev> <18656.patch.d78e68b1a45d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18656#discussion_r79146099
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/sddm/default.nix b/pkgs/applications/display-managers/sddm/default.nix
> @@ -69,7 +68,7 @@ in
>  stdenv.mkDerivation {
>    name = "sddm-${version}";
>  
> -  nativeBuildInputs = [ lndir makeQtWrapper ];
> +  nativeBuildInputs = [ extra-cmake-modules lndir makeQtWrapper ];

Is this really needed? This derivation is a wrapper so it shouldn't need any CMake-related dependencies...
