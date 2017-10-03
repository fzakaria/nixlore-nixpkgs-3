From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splint: Add darwin support
Date: Tue, 03 Oct 2017 20:25:26 +0000
Message-ID: <30038.rc142512514@nixpkgs.nixlore.dev>
In-Reply-To: <30038.patch.03bcadd40c4f@nixpkgs.nixlore.dev>
References: <30038@nixpkgs.nixlore.dev> <30038.patch.03bcadd40c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30038#discussion_r142512514
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/splint/default.nix b/pkgs/development/tools/analysis/splint/default.nix
> @@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
>      sha256 = "02pv8kscsrkrzip9r08pfs9xs98q74c52mlxzbii6cv6vx1vd3f7";
>    };
>  
> -  patches = [ ./tmpdir.patch ];
> +  patches = [ ./tmpdir.patch ] ++ lib.optional stdenv.isDarwin [ ./darwin.patch ];

`optional` will create a singleton list for you so this results in nested lists
