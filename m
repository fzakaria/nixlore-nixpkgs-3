From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] masterpdfeditor: 5.1.12 -> 5.1.60
Date: Sun, 16 Sep 2018 20:35:56 +0000
Message-ID: <46579.rc217926967@nixpkgs.nixlore.dev>
In-Reply-To: <46579.rc217896135@nixpkgs.nixlore.dev>
References: <46579@nixpkgs.nixlore.dev> <46579.rc217896135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46579#discussion_r217926967
X-GitHub-Login: ttuegel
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

Wrapping the program like this will surely break it for someone. Failing to wrap the program will also surely break it for someone. There is practically no way to support Qt applications in Nixpkgs in every configuration; something is going to be broken. The only important thing is that it works for you, the maintainer. If you're going to wrap, the `QT_PLUGIN_PATH` entry should be `${lib.getBin qtbase}/${qtbase.qtPluginPrefix}` instead of what is above.
