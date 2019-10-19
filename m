From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutecom: 0.50.0 -> 0.51.0
Date: Sat, 19 Oct 2019 22:08:59 +0000
Message-ID: <71385.rc336755578@nixpkgs.nixlore.dev>
In-Reply-To: <71385.rc336755570@nixpkgs.nixlore.dev>
References: <71385@nixpkgs.nixlore.dev> <71385.rc336755570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71385#discussion_r336755578
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cutecom/default.nix b/pkgs/tools/misc/cutecom/default.nix
> @@ -1,25 +1,33 @@
> [...]
> -    substituteInPlace CMakeLists.txt --replace "#find_package(Serialport REQUIRED)" "find_package(Qt5SerialPort REQUIRED)"
> +    substituteInPlace CMakeLists.txt \
> +      --replace "#find_package(Serialport REQUIRED)" "find_package(Qt5SerialPort REQUIRED)"
> +  '';
> +
> +  buildInputs = [ qtbase qtserialport cmake makeWrapper ];
> +
> +  postInstall = ''

see long thread at https://github.com/NixOS/nixpkgs/issues/65399
