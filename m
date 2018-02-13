From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acpica-tools: init at 20180209
Date: Tue, 13 Feb 2018 22:59:07 +0000
Message-ID: <34883.rc168030382@nixpkgs.nixlore.dev>
In-Reply-To: <34883.patch.2be15709635a@nixpkgs.nixlore.dev>
References: <34883@nixpkgs.nixlore.dev> <34883.patch.2be15709635a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34883#discussion_r168030382
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/acpica-tools/default.nix b/pkgs/tools/system/acpica-tools/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    "acpidump"
> +    "acpiexec"
> +    "acpihelp"
> +    "acpinames"
> +    "acpixtract"
> +  ];
> +
> +  buildInputs = [ bison flex ];

Both of these can be treated as `nativeBuildInputs`, if they are used only for codegen during the build.
