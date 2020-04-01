From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] surge: init at 1.7.1
Date: Wed, 01 Apr 2020 20:25:59 +0000
Message-ID: <82308.rc401888251@nixpkgs.nixlore.dev>
In-Reply-To: <82308.patch.018f0862ba57@nixpkgs.nixlore.dev>
References: <82308@nixpkgs.nixlore.dev> <82308.patch.018f0862ba57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82308#discussion_r401888251
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/surge/default.nix b/pkgs/applications/audio/surge/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  nativeBuildInputs = [ premake5 pkgconfig cmake ];
> +
> +  buildInputs = [  cairo libxkbcommon libxcb xcb-util-cursor xcbutilkeysyms ncurses which getopt python gnome3.zenity lato ];
> +
> +  patchPhase = ''
> +    patchShebangs build-linux.sh
> +    substituteInPlace src/common/SurgeStorage.cpp --replace "/usr/share/Surge" "$out/share/surge"
> +    cat src/common/SurgeStorage.cpp

```suggestion
```
no need for this
