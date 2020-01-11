From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-wide: fix more warning related to loaOf deprecation
Date: Sat, 11 Jan 2020 16:57:17 +0000
Message-ID: <77501.rc365531223@nixpkgs.nixlore.dev>
In-Reply-To: <77501.patch.13633bd21ac9@nixpkgs.nixlore.dev>
References: <77501@nixpkgs.nixlore.dev> <77501.patch.13633bd21ac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77501#discussion_r365531223
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -340,29 +340,91 @@ rec {
> [...]
> +                  name = "target"; # https://github.com/rycee/home-manager/blob/0e9b7aab3c6c27bf020402e0e2ef20b65c040552/modules/files.nix#L33
> +                }
> +                { path = [ "home-manager" "users" anyString "xdg" "configFile" ];
> +                  name = "target"; # https://github.com/rycee/home-manager/blob/54de0e1d79a1370e57a8f23bef89f99f9b92ab67/modules/misc/xdg.nix#L41
> +                }
> +                { path = [ "home-manager" "users" anyString "xdg" "dataFile" ];
> +                  name = "target"; # https://github.com/rycee/home-manager/blob/54de0e1d79a1370e57a8f23bef89f99f9b92ab67/modules/misc/xdg.nix#L58
> +                }

Home-manager isn't a nixos project, and while it would be very nice of us to try to not cause confusion over there it isn't our responsibility to have this in `lib/types.nix`. It just seems problematic, even if it isn't a difficult thing to do.
