From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gxplugins-lv2: init at 0.5
Date: Tue, 30 Oct 2018 00:00:33 +0000
Message-ID: <48847.rc229139028@nixpkgs.nixlore.dev>
In-Reply-To: <48847.patch.28cfc19fcccf@nixpkgs.nixlore.dev>
References: <48847@nixpkgs.nixlore.dev> <48847.patch.28cfc19fcccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48847#discussion_r229139028
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17103,6 +17103,8 @@ with pkgs;
>  
>    gxmessage = callPackage ../applications/misc/gxmessage { };
>  
> +  gxplugins.lv2 = callPackage ../applications/audio/gxplugins.lv2 { };

You cannot have a dot in an attribute name because nix will interpret that as the attibute `lv2` of the set `gxplugins`, which doesn't make sense here (that's why ofborg says zero builds). Please rename consistently to `gxplugins-lv2` (or another acceptable name).
