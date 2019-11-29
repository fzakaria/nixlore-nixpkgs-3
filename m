From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pango, pygtk: fixing up newer pango and pygtk
Date: Fri, 29 Nov 2019 09:37:24 +0000
Message-ID: <74282.rc352048244@nixpkgs.nixlore.dev>
In-Reply-To: <74282.rc350961643@nixpkgs.nixlore.dev>
References: <74282@nixpkgs.nixlore.dev> <74282.rc350961643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74282#discussion_r352048244
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pango/1.43.nix b/pkgs/development/libraries/pango/1.43.nix
> @@ -0,0 +1,88 @@
> [...]
> +  FONTCONFIG_FILE = makeFontsConf {
> +    fontDirectories = [ freefont_ttf ];
> +  };
> +
> +  doCheck = false; # /layout/valid-1.markup: FAIL
> +
> +  passthru = {
> +    updateScript = gnome3.updateScript {

If we only keep one (newest), then it should be fine to stay, right?
