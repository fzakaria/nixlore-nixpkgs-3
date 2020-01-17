From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notion: 3-2017050501 -> 3-2019050101
Date: Fri, 17 Jan 2020 03:57:38 +0000
Message-ID: <77855.rc367759641@nixpkgs.nixlore.dev>
In-Reply-To: <77855@nixpkgs.nixlore.dev>
References: <77855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77855#discussion_r367759641
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/notion/system-local-nixos.mk b/pkgs/applications/window-managers/notion/system-local-nixos.mk
> @@ -0,0 +1,11 @@
> [...]
> +# PRELOAD_MODULES needs to be 0;
> +# a bug prevents Notion to be compiled
> +# if this variable is set to 1
> +# https://github.com/raboof/notion/issues/202
> +PRELOAD_MODULES=0
> +
> +# Purity reasons
> +X11_PREFIX="/no-such-path"

Can these all not just be set buildFlags?
