From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tbs: updated to kernel-4.14
Date: Tue, 01 May 2018 14:29:20 +0000
Message-ID: <39389.rc185234004@nixpkgs.nixlore.dev>
In-Reply-To: <39389.patch.9b99738c84df@nixpkgs.nixlore.dev>
References: <39389@nixpkgs.nixlore.dev> <39389.patch.9b99738c84df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39389#discussion_r185234004
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tbs/default.nix b/pkgs/os-specific/linux/tbs/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  buildFlags = [ "VER=${kernel.modDirVersion}" ];
> +  installFlags = [ "DESTDIR=$(out)" ];
> +
> +  hardeningDisable = [ "pic" "format" ];
> +
> +  nativeBuildInputs = [ patchutils kmod perl perlPackages.ProcProcessTable ]
> +  ++ lib.optional (lib.versionAtLeast kernel.version "4.14") [ libelf ];

Use `++ kernel.moduleBuildDependencies` instead of this conditional.
