From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: firefox/wrapper.nix: make firefox wrapper configurable by the user
Date: Tue, 19 Mar 2019 13:22:12 +0000
Message-ID: <57554.rc266881783@nixpkgs.nixlore.dev>
In-Reply-To: <57554.rc266204473@nixpkgs.nixlore.dev>
References: <57554@nixpkgs.nixlore.dev> <57554.rc266204473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57554#discussion_r266881783
X-GitHub-Login: xaverdh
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

Well actually it doesn't compile at all locally on my machine (even the unmodified firefox-unwrapped).
The error is entirely uninformative:
collect2: error: ld returned 1 exit status
make[3]: *** [/build/firefox-65.0.2/config/rules.mk:712: libxul.so] Error 1
make[3]: Leaving directory '/build/firefox-65.0.2/obj-x86_64-pc-linux-gnu/toolkit/library'

Nothing interesting before or after that.
Do you know a way to get more verbose logging or something?
