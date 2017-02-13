From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polybar: init at 3.0.4
Date: Mon, 13 Feb 2017 19:31:20 +0000
Message-ID: <22222.rc100877059@nixpkgs.nixlore.dev>
In-Reply-To: <22222.patch.2ad43792ad51@nixpkgs.nixlore.dev>
References: <22222@nixpkgs.nixlore.dev> <22222.patch.2ad43792ad51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22222#discussion_r100877059
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polybar/default.nix b/pkgs/applications/misc/polybar/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +      (if mpdSupport    then mpd_clientlib else null)
> +
> +      (if i3Support || i3GapsSupport then jsoncpp else null)
> +      (if i3Support then i3 else null)
> +      (if i3GapsSupport then i3-gaps else null)
> +    ];
> +
> +    nativeBuildInputs = [

~~I think this should simply be `buildInputs`. `nativeBuildInputs` is used when cross-compiling, which isn't the case here.~~

*EDIT*: it actually makes sense to leave it as is, please disregard.
