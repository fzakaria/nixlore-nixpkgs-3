From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: firefox/wrapper.nix: make firefox wrapper configurable by the user
Date: Sun, 17 Mar 2019 15:31:14 +0000
Message-ID: <57554.rc266244850@nixpkgs.nixlore.dev>
In-Reply-To: <57554.rc266204319@nixpkgs.nixlore.dev>
References: <57554@nixpkgs.nixlore.dev> <57554.rc266204319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57554#discussion_r266244850
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -111,14 +126,55 @@ let
> [...]
> +          chmod a+rwx "$out/$f"
> +        done
> +
> +        # fix links and absolute references
> +        cd "${browser}"
> +
> +        find . -type l -print0 | while read -d $'\0' l; do
> +          target=$(readlink "$l" | ${replace}/bin/replace-literal -es -- "${browser}" "$out")

I want to change the location the symlink points to.
You suggest writing that into an intermediate file, and then running substituteInPlace on that?
