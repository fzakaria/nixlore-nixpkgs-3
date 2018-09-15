From: "apeyroux" <apeyroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] masterpdfeditor: 5.1.12 -> 5.1.60
Date: Sat, 15 Sep 2018 21:51:28 +0000
Message-ID: <46579.rc217896452@nixpkgs.nixlore.dev>
In-Reply-To: <46579.rc217896135@nixpkgs.nixlore.dev>
References: <46579@nixpkgs.nixlore.dev> <46579.rc217896135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46579#discussion_r217896452
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/masterpdfeditor/default.nix b/pkgs/applications/misc/masterpdfeditor/default.nix
> @@ -1,22 +1,26 @@
> [...]
> +  nativeBuildInputs = [ autoPatchelfHook makeWrapper ];
>  
>    buildInputs = [ nss qtbase qtsvg sane-backends stdenv.cc.cc ];
>  
>    dontStrip = true;
>  
> +  postInstall = ''
> +    wrapProgram $out/bin/masterpdfeditor5 --prefix QT_PLUGIN_PATH : ${qtbase}/lib/qt-5.${lib.versions.minor qtbase.version}/plugins

I encountered the same problem as: https://github.com/NixOS/nixpkgs/issues/24256 and I was able to fix it with this wrapper. What's weird is that we don't have the same error. I didn't need this wrapper with 5.1.12, only with 5.1.36.
