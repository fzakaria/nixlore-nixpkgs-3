From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Hylafaxplus
Date: Mon, 06 Aug 2018 10:25:05 +0000
Message-ID: <44496.rc207842644@nixpkgs.nixlore.dev>
In-Reply-To: <44496.rc207739011@nixpkgs.nixlore.dev>
References: <44496@nixpkgs.nixlore.dev> <44496.rc207739011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44496#discussion_r207842644
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/hylafaxplus/default.nix b/pkgs/servers/hylafaxplus/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    utillinux  # for `agetty` command
> +    zlib
> +    jbigkit  # optional
> +    lcms2  # optional
> +    openldap  # optional
> +    pam  # optional
> +  ];
> +  postPatch = ''. "${postPatch}"'';

No, spaces in the nix path are not supported and would break in many places. We prefer simpler code instead. Even if we would fix it, there are still many build systems and scripts that do not follow this assumption and we cannot fix all of them.
