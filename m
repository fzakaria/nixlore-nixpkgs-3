From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tlp: 1.2.2 -> 1.3.1
Date: Thu, 28 May 2020 02:01:47 +0000
Message-ID: <81087.rc431540899@nixpkgs.nixlore.dev>
In-Reply-To: <81087.patch.07cc033524ae@nixpkgs.nixlore.dev>
References: <81087@nixpkgs.nixlore.dev> <81087.patch.07cc033524ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81087#discussion_r431540899
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tlp/default.nix b/pkgs/tools/misc/tlp/default.nix
> @@ -1,81 +1,126 @@
> [...]
> -    "TLP_TLIB=${outRef}/share/tlp"
> -    "TLP_FLIB=${outRef}/share/tlp/func.d"
> -    "TLP_ULIB=${outRef}/lib/udev"
> -    "TLP_NMDSP=${outRef}/etc/NetworkManager/dispatcher.d"
> -    "TLP_SHCPL=${outRef}/share/bash-completion/completions"
> -    "TLP_MAN=${outRef}/share/man"
> -    "TLP_META=${outRef}/share/metainfo"
> +    "DESTDIR=${placeholder "out"}"

I think the upstream uses `DESTDIR` correctly (as demonstrated by `fix-makefile-sed.patch`) and the issue is that it does not support [GNU installation directories](http://www.gnu.org/prep/standards/html_node/Directory-Variables.html). Keeping this in mind, the correct solution would be  using `${placeholder "out"}` in place of `${outRef}` and asking upstream to make the path overridability more granular as per GNU guidelines.
