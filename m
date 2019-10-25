From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutecom: 0.50.0 -> 0.51.0
Date: Fri, 25 Oct 2019 18:54:48 +0000
Message-ID: <71385.rc339193806@nixpkgs.nixlore.dev>
In-Reply-To: <71385.rc339193646@nixpkgs.nixlore.dev>
References: <71385@nixpkgs.nixlore.dev> <71385.rc339193646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71385#discussion_r339193806
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cutecom/default.nix b/pkgs/tools/misc/cutecom/default.nix
> @@ -1,25 +1,28 @@
> [...]
> -    substituteInPlace CMakeLists.txt --replace "#find_package(Serialport REQUIRED)" "find_package(Qt5SerialPort REQUIRED)"
> +    substituteInPlace CMakeLists.txt \
> +      --replace "#find_package(Serialport REQUIRED)" "find_package(Qt5SerialPort REQUIRED)"
>    '';
> -  buildInputs = [qtbase qtserialport cmake];
>  
> -  meta = {
> +  nativeBuildInputs = [ cmake qtserialport ];

that and re-adding `qtbase`. see https://github.com/NixOS/nixpkgs/pull/71385#discussion_r339192970
