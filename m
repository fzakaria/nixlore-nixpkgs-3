From: "ObserverOfTime" <ObserverOfTime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterdiscordctl: init at 1.7.0
Date: Sat, 04 Jul 2020 07:06:24 +0000
Message-ID: <86943.rc449747524@nixpkgs.nixlore.dev>
In-Reply-To: <86943.patch.3e204f058955@nixpkgs.nixlore.dev>
References: <86943@nixpkgs.nixlore.dev> <86943.patch.3e204f058955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86943#discussion_r449747524
X-GitHub-Login: ObserverOfTime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/betterdiscordctl/default.nix b/pkgs/tools/misc/betterdiscordctl/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +      sha256 = "003zqd9ljb9h674sjwjvvdfs7q4cw0p1ydg3lax132vb4vz9k0zi";
> +    })
> +  ];
> +
> +  preBuild = ''
> +    substituteInPlace betterdiscordctl \
> +      --replace "DISABLE_UPGRADE=" "DISABLE_UPGRADE=1" \
> +      --replace "nix=" "nix=yes"

Please use `yes` instead of `1` for consistency.


Also, substituting `nix=` with `nix=yes` will affect the following line as well:
```diff
@@ -207,7 +207,7 @@ while :; do
       die_non_empty '--flatpak'
       ;;
     --nix)
-      nix=yes
+      nix=yesyes
       ;;
     --upgrade-url)
       if [[ ${2+x} ]]; then upgrade_url=$2; shift
```
It doesn't particularly matter in this case but I'd like to avoid it if possible.
