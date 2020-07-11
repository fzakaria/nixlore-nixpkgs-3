From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minigalaxy: init at 0.9.4
Date: Sat, 11 Jul 2020 21:41:14 +0000
Message-ID: <85658.rc453237906@nixpkgs.nixlore.dev>
In-Reply-To: <85658.patch.8418732f2920@nixpkgs.nixlore.dev>
References: <85658@nixpkgs.nixlore.dev> <85658.patch.8418732f2920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85658#discussion_r453237906
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/minigalaxy/default.nix b/pkgs/applications/misc/minigalaxy/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  propagatedBuildInputs = [ docutils pygobject3 requests steam-run webkitgtk ];
> +
> +  # Prevent homeless error
> +  preCheck = "export HOME=$PWD";
> +
> +  postFixup = ''
> +    # Run Linux games using the Steam Runtime by using steam-run in the wrapper
> +    sed -e 's/exec -a "$0"/exec -a "$0" steam-run/' -i $out/bin/minigalaxy

This fix breaks initial gog web authorization, so perhaps replace it with `steam-run-native`? User will be able to override it like `minigalaxy.override { steam-run-native = steam-run }` after authorization if needed.
```suggestion
    sed -e 's#exec -a "$0"#exec -a "$0" ${steam-run-native}/bin/steam-run#' -i $out/bin/minigalaxy
```
