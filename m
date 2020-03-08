From: "ymeister" <ymeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alsaequal: init at 0.6
Date: Sun, 08 Mar 2020 14:06:40 +0000
Message-ID: <82003.rc389372590@nixpkgs.nixlore.dev>
In-Reply-To: <82003.rc389350033@nixpkgs.nixlore.dev>
References: <82003@nixpkgs.nixlore.dev> <82003.rc389350033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82003#discussion_r389372590
X-GitHub-Login: ymeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/alsaequal/default.nix b/pkgs/tools/audio/alsaequal/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +  '';
> +
> +  preInstall = ''
> +    mkdir -p "$out/lib/alsa-lib"
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p "$out/etc"

Related to the issue below.
