From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 50629.cross compile libksba
Date: Mon, 19 Nov 2018 00:21:51 +0000
Message-ID: <50649.rc234470469@nixpkgs.nixlore.dev>
In-Reply-To: <50649.patch.cba12a095f7c@nixpkgs.nixlore.dev>
References: <50649@nixpkgs.nixlore.dev> <50649.patch.cba12a095f7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50649#discussion_r234470469
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libksba/default.nix b/pkgs/development/libraries/libksba/default.nix
> @@ -11,7 +11,9 @@ stdenv.mkDerivation rec {
>    outputs = [ "out" "dev" "info" ];
>  
>    buildInputs = [ gettext ];
> -  propagatedBuildInputs = [ libgpgerror ];

You should leave this in as it may need to be propagated in some places.
