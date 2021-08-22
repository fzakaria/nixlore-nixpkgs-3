From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Sun, 22 Aug 2021 16:50:37 +0000
Message-ID: <85039.rc693528339@nixpkgs.nixlore.dev>
In-Reply-To: <85039.patch.4392ff76c7ad@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev> <85039.patch.4392ff76c7ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#discussion_r693528339
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rasdaemon/default.nix b/pkgs/os-specific/linux/rasdaemon/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +    "--enable-hisi-ns-decode"
> +    "--enable-devlink"
> +    "--enable-diskerror"
> +    "--enable-memory-failure"
> +    "--enable-memory-ce-pfa"
> +    "--enable-amp-ns-decode"
> +  ]
> +  ++ lib.optionals (stdenv.isAarch64) [ "--enable-arm" ];

```suggestion
  ] ++ lib.optionals stdenv.isAarch64 [ "--enable-arm" ];
```
