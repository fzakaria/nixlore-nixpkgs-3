From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grpc, pythonPackges.grpcio, pythonPackages.grpcio-tools: update to 1.16.1
Date: Tue, 27 Nov 2018 01:24:37 +0000
Message-ID: <50672.rc236490112@nixpkgs.nixlore.dev>
In-Reply-To: <50672.patch.eb1bc3349a49@nixpkgs.nixlore.dev>
References: <50672@nixpkgs.nixlore.dev> <50672.patch.eb1bc3349a49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50672#discussion_r236490112
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protobuf/default.nix b/pkgs/development/python-modules/protobuf/default.nix
> @@ -16,6 +16,15 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [ protobuf google_apputils ];
>    buildInputs = [ google_apputils pyext ];
>  
> +  patches = [
> +    # Python 3.7 compatibility (remove when protobuf 3.7 is released)
> +    (fetchpatch {
> +      url = "https://github.com/protocolbuffers/protobuf/pull/4862.patch";

I don' think a patch from a **pull request** is the best place to retrieve this.
