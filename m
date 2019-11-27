From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdris2: use python3 for #74295
Date: Wed, 27 Nov 2019 21:58:33 +0000
Message-ID: <74373.rc351513308@nixpkgs.nixlore.dev>
In-Reply-To: <74373.patch.db091af22841@nixpkgs.nixlore.dev>
References: <74373@nixpkgs.nixlore.dev> <74373.patch.db091af22841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74373#discussion_r351513308
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/mpdris2/default.nix b/pkgs/tools/audio/mpdris2/default.nix
> @@ -17,8 +20,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ autoreconfHook ];
>    buildInputs = [ intltool pythonPackages.wrapPython ];
> -  propagatedBuildInputs = with pythonPackages; [ python pygtk dbus-python  ];
> -  pythonPath = with pythonPackages; [ mpd pygtk dbus-python notify mutagen ];
> +  pythonPath = with pythonPackages; [ pygobject3 mpd2 dbus-python mutagen ];
>    postInstall = "wrapPythonPrograms";

```suggestion
```

buildPythonApplication will do this.
