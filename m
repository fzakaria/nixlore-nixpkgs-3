From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Mindforger-1.48
Date: Tue, 20 Nov 2018 22:15:04 +0000
Message-ID: <50851.rc235189122@nixpkgs.nixlore.dev>
In-Reply-To: <50851.patch.6aacd9c08e46@nixpkgs.nixlore.dev>
References: <50851@nixpkgs.nixlore.dev> <50851.patch.6aacd9c08e46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50851#discussion_r235189122
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/mindforger/default.nix b/pkgs/applications/editors/mindforger/default.nix
> @@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
>  
>    doCheck = true;
>  
> +  enableParallelBuilding = true ;

Note: no harm in making it explicit.
But with cmake, meson and qmake this is actually the default. See https://nixos.org/nixpkgs/manual/#ssec-stdenv-attributes
