From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison: fix building on macOS with enableX11 = false
Date: Tue, 14 May 2019 21:57:06 +0000
Message-ID: <61483.rc284016872@nixpkgs.nixlore.dev>
In-Reply-To: <61483.rc284001503@nixpkgs.nixlore.dev>
References: <61483@nixpkgs.nixlore.dev> <61483.rc284001503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61483#discussion_r284016872
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/unison/default.nix b/pkgs/applications/networking/sync/unison/default.nix
> @@ -20,7 +20,7 @@ stdenv.mkDerivation (rec {
>    echo -e '\ninstall:\n\tcp $(FSMONITOR)$(EXEC_EXT) $(INSTALLDIR)' >> src/fsmonitor/linux/Makefile
>    '';
>  
> -  makeFlags = "INSTALLDIR=$(out)/bin/" + (if enableX11 then " UISTYLE=gtk2" else "")
> +  makeFlags = "INSTALLDIR=$(out)/bin/ UISTYLE=" + (if enableX11 then "gtk2" else "text")
>      + (if ! ocaml.nativeCompilers then " NATIVE=false" else "");

That looks good to me. I'll test it out this evening.

Edit: Well, it should be `lib.optional (!ocaml.nativeCompilers) "NATIVE=false"` but otherwise it looks good.
