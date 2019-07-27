From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vdr: fix shebang of svdrpsend
Date: Sat, 27 Jul 2019 10:21:36 +0000
Message-ID: <65458.rc307961066@nixpkgs.nixlore.dev>
In-Reply-To: <65458.patch.09a6b262c46f@nixpkgs.nixlore.dev>
References: <65458@nixpkgs.nixlore.dev> <65458.patch.09a6b262c46f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65458#discussion_r307961066
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vdr/default.nix b/pkgs/applications/video/vdr/default.nix
> @@ -41,7 +41,11 @@
>      mkdir -p $out/lib/vdr # only needed if vdr is started without any plugin
>      mkdir -p $out/share/vdr/conf
>      cp *.conf $out/share/vdr/conf
> -    '';
> +  '';
> +
> +  postFixup = ''
> +    patchShebangs $out/bin/svdrpsend

I believe the actual issue here is that `perl` is a `nativeBuildInputs`.
Can you see if moving `perl` to `buildInputs` fixes this for you? (removing this line also).
