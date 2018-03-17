From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rapid-photo-downloader: init at 0.9.9
Date: Sat, 17 Mar 2018 11:15:15 +0000
Message-ID: <36621.rc175255230@nixpkgs.nixlore.dev>
In-Reply-To: <36621.patch.e6f61bb93342@nixpkgs.nixlore.dev>
References: <36621@nixpkgs.nixlore.dev> <36621.patch.e6f61bb93342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36621#discussion_r175255230
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/rapid-photo-downloader/default.nix b/pkgs/applications/graphics/rapid-photo-downloader/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    substituteInPlace raphodo/copyfiles.py \
> +      --replace "import problemnotification" "import raphodo.problemnotification"
> +  '';
> +
> +  nativeBuildInputs = [ file intltool ];
> +
> +  buildInputs = [
> +    gobjectIntrospection

Shouldn't this go into `nativeBuildInputs`?
