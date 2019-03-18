From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: firefox/wrapper.nix: make firefox wrapper configurable by the user
Date: Mon, 18 Mar 2019 08:33:32 +0000
Message-ID: <57554.rc266334746@nixpkgs.nixlore.dev>
In-Reply-To: <57554.rc266204473@nixpkgs.nixlore.dev>
References: <57554@nixpkgs.nixlore.dev> <57554.rc266204473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57554#discussion_r266334746
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -111,14 +126,55 @@ let
>          cp -R --no-preserve=mode,ownership ${browser}/Applications/${browserName}.app $out/Applications
>          rm -f $out${browser.execdir or "/bin"}/${browserName}
>        '' + ''
> -        if [ ! -x "${browser}${browser.execdir or "/bin"}/${browserName}" ]
> +
> +        # Link the runtime. The executable itself has to be copied,

Takes 1.5hrs [on hydra](https://hydra.nixos.org/build/90727448#tabs-summary), so at least it is not as ridiculous as chromium.
