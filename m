From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-tweak: init at 20.10.0
Date: Sat, 25 Apr 2020 12:28:06 +0000
Message-ID: <85955.rc415052912@nixpkgs.nixlore.dev>
In-Reply-To: <85955.r400388620@nixpkgs.nixlore.dev>
References: <85955@nixpkgs.nixlore.dev> <85955.r400388620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85955#discussion_r415052912
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mate-tweak/default.nix b/pkgs/tools/misc/mate-tweak/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +  prePatch = ''
> +    # mate-tweak hardcodes absolute paths everywhere. Nuke from orbit.
> +    find . -type f -exec sed -i \
> +      -e s,/usr/lib/mate-tweak,$out/lib/mate-tweak,g \
> +      {} +
> +  '';
> +
> +  preDistPhases = [ "fixPaths" ];

This can be `postInstall`, which is by far more common than `preDistPhases`
