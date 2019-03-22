From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-desktop: init at 1.0.4
Date: Fri, 22 Mar 2019 18:23:04 +0000
Message-ID: <57838.rc268288964@nixpkgs.nixlore.dev>
In-Reply-To: <57838.patch.839c988dd0f7@nixpkgs.nixlore.dev>
References: <57838@nixpkgs.nixlore.dev> <57838.patch.839c988dd0f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57838#discussion_r268288964
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/riot/riot-desktop.nix b/pkgs/applications/networking/instant-messengers/riot/riot-desktop.nix
> @@ -0,0 +1,79 @@
> +{ stdenv, fetchFromGitHub, yarn2nix, makeDesktopItem, electron, riot-web }:
> +
> +let
> +  executableName = "riot-desktop";
> +  version = "1.0.4";
> +  riot-web-src = fetchFromGitHub {

We have a [riot-web](https://github.com/NixOS/nixpkgs/blob/2d6c19efd64f416239d382cd83d27d1985b7ecb3/pkgs/applications/networking/instant-messengers/riot/riot-web.nix). Confused with why we have that or if it should be consolidated.

At any rate we could use the `${riot-web.src}` attribute.
