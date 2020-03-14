From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] projectm: adopt, Qt{4->5}, {2->3}1.3, patch rpath, clean-up closure
Date: Sat, 14 Mar 2020 19:26:56 +0000
Message-ID: <82427.rc392612871@nixpkgs.nixlore.dev>
In-Reply-To: <82427.patch.b830e120315d@nixpkgs.nixlore.dev>
References: <82427@nixpkgs.nixlore.dev> <82427.patch.b830e120315d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82427#discussion_r392612871
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/projectm/default.nix b/pkgs/applications/audio/projectm/default.nix
> @@ -1,57 +1,66 @@
> [...]
> +    which
> +  ];
>  
> -  patch_gcc6 = fetchpatch {
> -    url = https://raw.githubusercontent.com/gentoo/gentoo/45abd63abc6644b6e177c057b5b42d894dbf8e29/media-libs/libprojectm/files/libprojectm-2.1.0-fix-c++14.patch;
> -    sha256 = "1i50scxv1jlqvb3jm3sql89a7wqckxhlpvnhz20vvmm1kii6lrsn";
> -  };
> +  outputs = [ "bin" "dev" "out" ]; # NOTE: 2019-10-05: libprojectM in "lib" creates a cyclic dependency on the "out"

I suggest that you don't use multiple outputs here. The gains are very small because of a single one reverse dependency (which you break because of this). And you get extra maintenance burden because of a custom autotools/makefile-based build system.
