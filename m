From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add optional manylinux1 (PEP 513) support for Python
Date: Fri, 15 Feb 2019 09:47:42 +0000
Message-ID: <55812.rc257166228@nixpkgs.nixlore.dev>
In-Reply-To: <55812.patch.12154b1788a4@nixpkgs.nixlore.dev>
References: <55812@nixpkgs.nixlore.dev> <55812.patch.12154b1788a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55812#discussion_r257166228
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/manylinux1.nix b/pkgs/development/interpreters/python/manylinux1.nix
> @@ -0,0 +1,73 @@
> [...]
> +    "libgthread-2.0.so.0"
> +    "libglib-2.0.so.0"
> +  ];
> +
> +  # The desired libraries can be collectively found in these packages
> +  libs = [glib libGL ncurses5 xorg.libX11 xorg.libXrender xorg.libXext xorg.libICE xorg.libSM glibc gcc7.cc];
> +
> +  package = stdenv.mkDerivation {

consider using `runCommand`
