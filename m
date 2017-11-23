From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] FeedReader 2.0
Date: Thu, 23 Nov 2017 18:25:34 +0000
Message-ID: <26090.rc152857884@nixpkgs.nixlore.dev>
In-Reply-To: <26090.patch.5d88b73cef17@nixpkgs.nixlore.dev>
References: <26090@nixpkgs.nixlore.dev> <26090.patch.5d88b73cef17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26090#discussion_r152857884
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/feedreader/default.nix b/pkgs/applications/networking/feedreaders/feedreader/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    make
> +  '';
> +
> +  preFixup = ''
> +    glib-compile-schemas $out/share/gsettings-schemas/${name}/glib-2.0/schemas
> +    for exe in $out/bin/*
> +    do
> +      wrapProgram "$exe" \

Add `wrapGAppsHook` to `nativeBuildInputs` to populate the variables automatically.
