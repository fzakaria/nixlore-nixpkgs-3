From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: add pipewire patch for wayland users
Date: Wed, 08 Apr 2020 21:10:32 +0000
Message-ID: <84233.rc405817049@nixpkgs.nixlore.dev>
In-Reply-To: <84233.rc403510406@nixpkgs.nixlore.dev>
References: <84233@nixpkgs.nixlore.dev> <84233.rc403510406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84233#discussion_r405817049
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -94,6 +94,7 @@ stdenv.mkDerivation ({
>    patches = [
>      ./env_var_for_system_dir.patch
>    ]
> +  ++ lib.optional waylandSupport ./fedora-pipewire.patch

@jtojnar I'll update. Please note, this isn't the Fedora patch though (when I took the relevant patch from master, it didn't build, idk if our Firefox is newer?). This patch is here, which I believe was the repo building the Nightly Flatpak that most folks have been using for quite sometime: https://github.com/xhorak/firefox-devedition-flatpak
