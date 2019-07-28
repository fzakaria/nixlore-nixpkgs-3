From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vdr: fix shebang of svdrpsend
Date: Sun, 28 Jul 2019 09:41:56 +0000
Message-ID: <65458.rc307993657@nixpkgs.nixlore.dev>
In-Reply-To: <65458.rc307961066@nixpkgs.nixlore.dev>
References: <65458@nixpkgs.nixlore.dev> <65458.rc307961066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65458#discussion_r307993657
X-GitHub-Login: ck3d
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

You are right, adding `perl` to `buildInputs` fixed the issue. I kept `perl` also in `nativeBuildInputs` since it is used during building.
