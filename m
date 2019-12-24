From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-plugins: 1.1.10 -> 1.1.13
Date: Tue, 24 Dec 2019 15:58:15 +0000
Message-ID: <76317.rc361192134@nixpkgs.nixlore.dev>
In-Reply-To: <76317.patch.5aa18d71ff97@nixpkgs.nixlore.dev>
References: <76317@nixpkgs.nixlore.dev> <76317.patch.5aa18d71ff97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76317#discussion_r361192134
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lsp-plugins/default.nix b/pkgs/applications/audio/lsp-plugins/default.nix
> @@ -1,40 +1,28 @@
> [...]
> -    # for https://github.com/sadko4u/lsp-plugins/issues/7#issuecomment-426561549 :
> -    sed -i '/X11__NET_WM_WINDOW_TYPE_DOCK;/d' ./src/ui/ws/x11/X11Window.cpp
> -    runHook postPatch
> -  '';
> -
>    doCheck = true;
>  
>    checkPhase = ''

`buildFlags` should be a list.
