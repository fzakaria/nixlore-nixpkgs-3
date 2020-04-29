From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.window-is-ready-remover: init at unstable-2020-03-25
Date: Wed, 29 Apr 2020 23:15:28 +0000
Message-ID: <86361.rc417666442@nixpkgs.nixlore.dev>
In-Reply-To: <86361.patch.e523407d8006@nixpkgs.nixlore.dev>
References: <86361@nixpkgs.nixlore.dev> <86361.patch.e523407d8006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86361#discussion_r417666442
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/window-is-ready-remover/default.nix b/pkgs/desktops/gnome-3/extensions/window-is-ready-remover/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "window-is-ready-remover";
> +  version = "1.02";
> +
> +  src = fetchFromGitHub {
> +    owner = "nunofarruca";
> +    repo = "WindowIsReady_Remover";
> +    rev = "a9f9b3a060a6ba8eec71332f39dc2569b6e93761";

Could you ask upstream to add git tags for releases? It will be easier to update this in the future and also safer.
