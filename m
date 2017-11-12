From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsmbios: 2.3.2 -> 2.3.3
Date: Sun, 12 Nov 2017 04:23:08 +0000
Message-ID: <31538.rc150399868@nixpkgs.nixlore.dev>
In-Reply-To: <31538.patch.11c92ba6baef@nixpkgs.nixlore.dev>
References: <31538@nixpkgs.nixlore.dev> <31538.patch.11c92ba6baef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31538#discussion_r150399868
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libsmbios/default.nix b/pkgs/os-specific/linux/libsmbios/default.nix
> @@ -1,36 +1,38 @@
> [...]
> +  configureFlags = [ "--disable-python" "--disable-graphviz" ];
>  
> -  # It tries to install some Python stuff even when Python is disabled.
> -  installFlags = "pkgpythondir=$(TMPDIR)/python";
> +  enableParallelBuilding = true;
>  
> -  postInstall =
> +  postInstall =

can you remove this trailing whitespace?
