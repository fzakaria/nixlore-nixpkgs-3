From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: add `theme` option
Date: Mon, 12 Mar 2018 13:42:13 +0000
Message-ID: <36785.rc173799418@nixpkgs.nixlore.dev>
In-Reply-To: <36785.patch.26a4e02e956e@nixpkgs.nixlore.dev>
References: <36785@nixpkgs.nixlore.dev> <36785.patch.26a4e02e956e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36785#discussion_r173799418
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi/wrapper.nix b/pkgs/applications/misc/rofi/wrapper.nix
> @@ -0,0 +1,14 @@
> [...]
> +
> +  buildInputs = [ makeWrapper ];
> +
> +  postBuild = lib.optionalString (theme != null) ''
> +    wrapProgram "$out/bin/rofi" --add-flags "-theme ${theme}"
> +  '';
> +
> +  inherit (rofi_unwrapped) meta;

maybe do 

```nix
meta = rofi-unwrapped.meta // {
  # prefer wrapper over the package
  priority = (rofi-unwrapped.meta.priority or 0) -1;
}
