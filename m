From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.measurement: now python3 only
Date: Sat, 30 Nov 2019 02:12:22 +0000
Message-ID: <73122.rc352262331@nixpkgs.nixlore.dev>
In-Reply-To: <73122@nixpkgs.nixlore.dev>
References: <73122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73122#discussion_r352262331
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/myfitnesspal/default.nix b/pkgs/development/python-modules/myfitnesspal/default.nix
> @@ -1,11 +1,13 @@
> [...]
>  , blessed, keyring, keyrings-alt, lxml, measurement, python-dateutil, requests, six
>  , mock, nose }:
>  
>  buildPythonPackage rec {
>    pname = "myfitnesspal";
>    version = "1.13.4";
>  
> +  disabled = !isPy3k;

this isn't really needed, as measurement will transitively make this python3 only
