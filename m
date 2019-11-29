From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pango, pygtk: fixing up newer pango and pygtk
Date: Fri, 29 Nov 2019 11:53:43 +0000
Message-ID: <74282.rc352101126@nixpkgs.nixlore.dev>
In-Reply-To: <74282.rc350961643@nixpkgs.nixlore.dev>
References: <74282@nixpkgs.nixlore.dev> <74282.rc350961643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74282#discussion_r352101126
X-GitHub-Login: jtojnar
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

Yup. It looks good to me now.
