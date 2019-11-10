From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rasdaemon: init at 0.6.4
Date: Sun, 10 Nov 2019 09:10:01 +0000
Message-ID: <73149.rc344480362@nixpkgs.nixlore.dev>
In-Reply-To: <73149.patch.e8fa0e8ad58e@nixpkgs.nixlore.dev>
References: <73149@nixpkgs.nixlore.dev> <73149.patch.e8fa0e8ad58e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73149#discussion_r344480362
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rasdaemon/default.nix b/pkgs/os-specific/linux/rasdaemon/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +  # these directories on startup. (see postFixup)
> +  postConfigure = ''
> +    sed -e '/$(install_sh) -d "$(DESTDIR)\/var\/lib\/rasdaemon"/d' \
> +    -e '/$(install_sh) -d "$(DESTDIR)\/etc\/ras\/dimm_labels.d"/d' \
> +    -i Makefile
> +  '';
> +
> +  inherit doCheck;

```suggestion
  doCheck = true;
```
