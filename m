From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] partition-manager: 3.0.1 -> 3.3.1
Date: Mon, 21 May 2018 23:47:27 +0000
Message-ID: <40895.rc189743845@nixpkgs.nixlore.dev>
In-Reply-To: <40895.patch.d0b6e7e65b77@nixpkgs.nixlore.dev>
References: <40895@nixpkgs.nixlore.dev> <40895.patch.d0b6e7e65b77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40895#discussion_r189743845
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/partition-manager/default.nix b/pkgs/tools/misc/partition-manager/default.nix
> @@ -1,26 +1,36 @@
> [...]
>    };
>  
> +  enableParallelBuilding = true;
> +
> +  nativeBuildInputs = [ extra-cmake-modules kdoctools wrapGAppsHook ];
> +
> +  # refer to kpmcore for the use of eject
> +  buildInputs = [ eject libatasmart utillinux makeWrapper ];

`makeWrapper` belongs in `nativeBuildInputs`.
