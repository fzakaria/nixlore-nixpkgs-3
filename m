From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akira-unstable: init at 2019-10-12
Date: Thu, 28 Nov 2019 15:37:07 +0000
Message-ID: <74332.rc351843547@nixpkgs.nixlore.dev>
In-Reply-To: <74332.r324360046@nixpkgs.nixlore.dev>
References: <74332@nixpkgs.nixlore.dev> <74332.r324360046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74332#discussion_r351843547
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/akira/meson-post-install.patch b/pkgs/applications/graphics/akira/meson-post-install.patch
> @@ -0,0 +1,10 @@
> [...]
> +--- a/meson.build
> ++++ b/meson.build
> +@@ -65,5 +65,3 @@ add_global_arguments(['-DG_LOG_DOMAIN="Akira"'], language:'c')
> + subdir('src')
> + subdir('data')
> + subdir('po')
> +-
> +-meson.add_install_script('build-aux/meson/post_install.py')

Please don't do this. What you probably need to do in the expression is add
`desktop-file-utils` and `python3` to `nativeBuildInputs` and patch the shebang https://github.com/NixOS/nixpkgs/blob/4e8c2f08b01486f2de0c7eb2468932e94b28030c/pkgs/desktops/pantheon/apps/elementary-code/default.nix#L86.
