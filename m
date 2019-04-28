From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kernelshark: init at 0.9.8 & trace-cmd: 2.6 -> 2.8.3
Date: Sun, 28 Apr 2019 12:04:07 +0000
Message-ID: <60367.rc279191651@nixpkgs.nixlore.dev>
In-Reply-To: <60367.rc279189355@nixpkgs.nixlore.dev>
References: <60367@nixpkgs.nixlore.dev> <60367.rc279189355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60367#discussion_r279191651
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/trace-cmd/default.nix b/pkgs/os-specific/linux/trace-cmd/default.nix
> @@ -1,25 +1,39 @@
> [...]
> -  configurePhase = "true";
> -  buildPhase     = "make prefix=$out MANPAGE_DOCBOOK_XSL=${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl all doc";
> -  installPhase   = "make prefix=$out install install_doc";
> +  outputs = [ "out" "lib" "dev" "man" ];
> +
> +  MANPAGE_DOCBOOK_XSL="${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl";
> +
> +  buildPhase = "make trace-cmd libs doc";

It seems to be caused by generic builder adding `SHELL` variable:

https://github.com/NixOS/nixpkgs/blob/9dd1bbc9f39fced89aef15de3cc4f50da1fca3d6/pkgs/stdenv/generic/setup.sh#L1027

Which is extremely weird, since the makefiles do not seem to refer to `SHELL`. And even weider, the linking error is from not finding a symbol that is in the same file:

```
/nix/store/1kl6ms8x56iyhylb2r83lq7j3jbnix7w-binutils-2.31.1/bin/ld: /build/trace-cmd-a8faf36/tracecmd/trace-record.o: in function `reset_event_pid':
/build/trace-cmd-a8faf36/tracecmd/trace-record.c:3850: undefined reference to `add_event_pid'
collect2: error: ld returned 1 exit status
```
