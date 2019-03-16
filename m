From: "f--t" <f--t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: 4.1.7.101 -> 4.1.8
Date: Sat, 16 Mar 2019 11:06:27 +0000
Message-ID: <57511.rc266197835@nixpkgs.nixlore.dev>
In-Reply-To: <57511.rc265930758@nixpkgs.nixlore.dev>
References: <57511@nixpkgs.nixlore.dev> <57511.rc265930758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57511#discussion_r266197835
X-GitHub-Login: f--t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/krita/default.nix b/pkgs/applications/graphics/krita/default.nix
> @@ -5,39 +5,46 @@
> [...]
>    src = fetchurl {
>      url = "https://download.kde.org/stable/krita/${major}.${minor}/${name}.tar.gz";
> -    sha256 = "0pvghb17vj3y19wa1n1zfg3yl5206ir3y45znrgdgdw076m5pjav";
> +    sha256 = "0h2rplc76r82b8smk61zci1ijj9xkjmf20pdqa8fc2lz4zicjxh4";
>    };
>  
> -  nativeBuildInputs = [ cmake extra-cmake-modules ];
> +  propagatedBuildInputs = [ python3Packages.pyqt5 ];

seems to work fine with buildInputs only
