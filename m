From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma: 5.11.5 -> 5.12.1
Date: Thu, 08 Feb 2018 09:41:38 +0000
Message-ID: <34726.rc166877479@nixpkgs.nixlore.dev>
In-Reply-To: <34726.patch.1de98e85681e@nixpkgs.nixlore.dev>
References: <34726@nixpkgs.nixlore.dev> <34726.patch.1de98e85681e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34726#discussion_r166877479
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-workspace/plasma-workspace.patch b/pkgs/desktops/plasma-5/plasma-workspace/plasma-workspace.patch
> @@ -814,32 +809,26 @@ index 9f875110..2a7a2a70 100644
> [...]
> --  qdbus=qdbus
> +-  configDir=${HOME}/.config; #this is the default, http://standards.freedesktop.org/basedir-spec/basedir-spec-latest.html
>  +# we have to unset this for Darwin since it will screw up KDE's dynamic-loading
>  +unset DYLD_FORCE_FLAT_NAMESPACE
>  +
>  +export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
> -+@NIXPKGS_MKDIR@ -p "$XDG_CONFIG_HOME"
> ++_MKDIR@ -p "$XDG_CONFIG_HOME"

`_MKDIR` needs to be `NIXPKGS_MKDIR`
