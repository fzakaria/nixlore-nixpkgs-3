From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] khal: build and install man page
Date: Tue, 20 Aug 2019 05:06:37 +0000
Message-ID: <66962.rc315507877@nixpkgs.nixlore.dev>
In-Reply-To: <66962.rc315505105@nixpkgs.nixlore.dev>
References: <66962@nixpkgs.nixlore.dev> <66962.rc315505105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66962#discussion_r315507877
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/khal/default.nix b/pkgs/applications/misc/khal/default.nix
> @@ -26,11 +26,16 @@ with python3.pkgs; buildPythonApplication rec {
> [...]
>    checkInputs = [ pytest ];
>  
>    postInstall = ''
> +    # zsh completion
>      install -D misc/__khal $out/share/zsh/site-functions/__khal
> +
> +    # man page
> +    make -C doc man

doesn't seem like it https://github.com/pimutils/khal/blob/master/doc/Makefile
