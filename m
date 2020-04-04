From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: add pipewire patch for wayland users
Date: Sat, 04 Apr 2020 19:57:58 +0000
Message-ID: <84233.rc403510406@nixpkgs.nixlore.dev>
In-Reply-To: <84233.patch.31e54cdde340@nixpkgs.nixlore.dev>
References: <84233@nixpkgs.nixlore.dev> <84233.patch.31e54cdde340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84233#discussion_r403510406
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

will update the filename
