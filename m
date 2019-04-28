From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kernelshark: init at 0.9.8 & trace-cmd: 2.6 -> 2.8.3
Date: Sun, 28 Apr 2019 11:14:37 +0000
Message-ID: <60367.rc279189673@nixpkgs.nixlore.dev>
In-Reply-To: <60367.patch.c9c895062fc3@nixpkgs.nixlore.dev>
References: <60367@nixpkgs.nixlore.dev> <60367.patch.c9c895062fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60367#discussion_r279189673
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/trace-cmd/default.nix b/pkgs/os-specific/linux/trace-cmd/default.nix
> @@ -1,25 +1,39 @@
> [...]
> -  installPhase   = "make prefix=$out install install_doc";
> +  outputs = [ "out" "lib" "dev" "man" ];
> +
> +  MANPAGE_DOCBOOK_XSL="${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl";
> +
> +  buildPhase = "make trace-cmd libs doc";
> +
> +  installPhase = ''

You should use

```nix
installTargets = [ "install_cmd" "install_libs" "install_man" ];
installFlags = [
  "bindir=${placeholder "out"}/bin"
  "man_dir=${placeholder "man"}/share/man"
  "libdir=${placeholder "lib"}/lib"
  "includedir=${placeholder "dev"}/include/trace-cmd"
  "BASH_COMPLETE_DIR=${placeholder "out"}/etc/bash_completion.d"
];
```
