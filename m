From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openmoji-black,openmoji-color: init at 12.0.0
Date: Thu, 03 Oct 2019 09:38:52 +0000
Message-ID: <70177.rc330948607@nixpkgs.nixlore.dev>
In-Reply-To: <70177.rc330510786@nixpkgs.nixlore.dev>
References: <70177@nixpkgs.nixlore.dev> <70177.rc330510786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70177#discussion_r330948607
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/openmoji/default.nix b/pkgs/data/fonts/openmoji/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +      basename=$(basename "$f" .svg)
> +      hexcodes+=(''${basename//-/ })
> +      filename=$(basename "$f");
> +      cp "./color/svg/$filename" "./font/tmp-color/$filename"
> +      cp "./black/svg/$filename" "./font/tmp-black/$filename"
> +    done
> +
> +    hexcodes=($(uniq<<<"$hexcodes"))

Cherry-picked
