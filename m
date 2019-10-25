From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutecom: 0.50.0 -> 0.51.0
Date: Fri, 25 Oct 2019 18:52:30 +0000
Message-ID: <71385.rc339192970@nixpkgs.nixlore.dev>
In-Reply-To: <71385.rc336759668@nixpkgs.nixlore.dev>
References: <71385@nixpkgs.nixlore.dev> <71385.rc336759668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71385#discussion_r339192970
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cutecom/default.nix b/pkgs/tools/misc/cutecom/default.nix
> @@ -1,25 +1,33 @@
> [...]
>  
>    preConfigure = ''
> -    substituteInPlace CMakeLists.txt --replace "#find_package(Serialport REQUIRED)" "find_package(Qt5SerialPort REQUIRED)"
> +    substituteInPlace CMakeLists.txt \
> +      --replace "#find_package(Serialport REQUIRED)" "find_package(Qt5SerialPort REQUIRED)"
> +  '';
> +
> +  buildInputs = [ qtbase qtserialport cmake makeWrapper ];

So those dependencies are needed, the callPackage function just ensures they're from the correct scope. But `cmake` should be native :+1:
