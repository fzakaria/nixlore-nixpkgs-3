From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] QOwnNotes: init at 17.03.08
Date: Thu, 16 Feb 2017 09:33:32 +0000
Message-ID: <22836.rc101476167@nixpkgs.nixlore.dev>
In-Reply-To: <22836.rc101353850@nixpkgs.nixlore.dev>
References: <22836@nixpkgs.nixlore.dev> <22836.rc101353850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22836#discussion_r101476167
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qownnotes/default.nix b/pkgs/applications/misc/qownnotes/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "refs/tags/linux-b2804-185423";
> +    url = "https://github.com/pbek/QOwnNotes";
> +    sha256 = "0fknc6ajnzcdsmxd9q15i23v2lbpcp3scgq51izclkg8yd9i9lys";
> +  };
> +
> +  buildInputs = [ qt5.qtbase qt5.qtmultimedia qt5.qtscript ];
> +
> +  configurePhase = ''

In this project the `.pro` file is located in `src`. Does `qmakeHook` have an option to deal with that?

The project also has a cmake build setup which also needs tweaking because the translations try to install in `qt-base`.


```
-- Install configuration: "Release"
CMake Error at src/cmake_install.cmake:44 (file):
  file cannot create directory:
  /nix/store/zacdil7n5av96y85rp0l74hnxw29kk4z-qtbase-5.6.2/translations.
  Maybe need administrative privileges.
Call Stack (most recent call first):
  cmake_install.cmake:37 (include)
```
