From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-tweak: init at 20.10.0
Date: Sat, 25 Apr 2020 12:57:03 +0000
Message-ID: <85955.rc415057878@nixpkgs.nixlore.dev>
In-Reply-To: <85955.r400388620@nixpkgs.nixlore.dev>
References: <85955@nixpkgs.nixlore.dev> <85955.r400388620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85955#discussion_r415057878
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mate-tweak/default.nix b/pkgs/tools/misc/mate-tweak/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +  dontWrapGApps = true;
> +
> +  # Arguments to be passed to `makeWrapper`, only used by buildPython*
> +  preFixup = ''
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +  '';
> +
> +  prePatch = ''

Change to `postPatch`, to avoid potential conflicts if someone adds a patch later.
