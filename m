From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutecom: 0.50.0 -> 0.51.0
Date: Fri, 25 Oct 2019 23:00:58 +0000
Message-ID: <71385.rc339265917@nixpkgs.nixlore.dev>
In-Reply-To: <71385.rc339193646@nixpkgs.nixlore.dev>
References: <71385@nixpkgs.nixlore.dev> <71385.rc339193646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71385#discussion_r339265917
X-GitHub-Login: oxzi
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

Done. Thanks for your review.
