From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pop-gtk-theme: init at 2019-11-13
Date: Wed, 11 Dec 2019 16:31:33 +0000
Message-ID: <75494.rc356703208@nixpkgs.nixlore.dev>
In-Reply-To: <75494.patch.79850f5df836@nixpkgs.nixlore.dev>
References: <75494@nixpkgs.nixlore.dev> <75494.patch.79850f5df836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75494#discussion_r356703208
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/pop-gtk/default.nix b/pkgs/data/themes/pop-gtk/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "pop-gtk-theme";
> +  version = "3.1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "pop-os";
> +    repo = "gtk-theme";
> +    rev = "d485d9aa2cf732c691260b29385807ab99b48e03";

You can use `rev = version` here to fetch the archive from upstream `3.1.2` tagged release.
