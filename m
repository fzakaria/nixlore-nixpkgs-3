From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmdk: init at 1.4.1
Date: Sun, 05 Aug 2018 13:48:05 +0000
Message-ID: <44485.rc207737232@nixpkgs.nixlore.dev>
In-Reply-To: <44485.patch.95c81c4ebe22@nixpkgs.nixlore.dev>
References: <44485@nixpkgs.nixlore.dev> <44485.patch.95c81c4ebe22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44485#discussion_r207737232
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pmdk/default.nix b/pkgs/development/libraries/pmdk/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +           sha256 = "0ylif2ws1zz5dcfgidmm7nyhmvshclcas22gyx7zhyrkq2zs5npc";
> +       };
> +
> +       buildInputs = [
> +          pkgconfig
> +          autoconf
> +          automake
> +          doxygen

pkgconfig autoconf automake and doxygen are probably only needed at build time so should be `nativeBuildInputs`
