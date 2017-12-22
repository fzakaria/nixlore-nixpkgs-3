From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rhvoice: init at 0.5
Date: Fri, 22 Dec 2017 22:06:10 +0000
Message-ID: <32979.rc158563513@nixpkgs.nixlore.dev>
In-Reply-To: <32979.patch.9b0d45ad89ab@nixpkgs.nixlore.dev>
References: <32979@nixpkgs.nixlore.dev> <32979.patch.9b0d45ad89ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32979#discussion_r158563513
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/rhvoice/default.nix b/pkgs/applications/audio/rhvoice/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  # 1. Scons creates an independent environment that assumes standard POSIX paths.
> +  #    The patch is needed to push the nix environment.
> +  #    - PATH
> +  #    - PKG_CONFIG_PATH, to find available (sound) libraries
> +  #    - RPATH, to link to the newly built libraries
> +  # 2. Some data is being zipped. Zip can't handle files from 1970.
> +  #
> +  postPatch = ''

Could you make this a proper patch?
