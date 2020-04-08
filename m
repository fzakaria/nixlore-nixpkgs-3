From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: add pipewire patch for wayland users
Date: Wed, 08 Apr 2020 15:58:30 +0000
Message-ID: <84233.rc405634482@nixpkgs.nixlore.dev>
In-Reply-To: <84233.rc403510406@nixpkgs.nixlore.dev>
References: <84233@nixpkgs.nixlore.dev> <84233.rc403510406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84233#discussion_r405634482
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -94,6 +94,7 @@ stdenv.mkDerivation ({
>    patches = [
>      ./env_var_for_system_dir.patch
>    ]
> +  ++ lib.optional waylandSupport ./fedora-pipewire.patch

Could you fetch it from fedora instead of putting it in-tree?
