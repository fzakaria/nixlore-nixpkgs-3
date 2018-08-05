From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Hylafaxplus
Date: Sun, 05 Aug 2018 17:43:10 +0000
Message-ID: <44496.rc207743605@nixpkgs.nixlore.dev>
In-Reply-To: <44496.rc207739011@nixpkgs.nixlore.dev>
References: <44496@nixpkgs.nixlore.dev> <44496.rc207739011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44496#discussion_r207743605
X-GitHub-Login: Yarny0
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

[I guess that's a "not"]
Is that certain? I recall reading somewhere that the directory of the nix store may be changed (at the price of a complete rebuild of all packages). I generally try to be on the safe side with spaces or other shell characters.
