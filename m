From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] init pythonPackages.firetv for home-assistant
Date: Sun, 24 Feb 2019 23:05:30 +0000
Message-ID: <56324.rc259646481@nixpkgs.nixlore.dev>
In-Reply-To: <56324.patch.273dd192c0af@nixpkgs.nixlore.dev>
References: <56324@nixpkgs.nixlore.dev> <56324.patch.273dd192c0af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56324#discussion_r259646481
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adb-homeassistant/default.nix b/pkgs/development/python-modules/adb-homeassistant/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  checkInputs = [ m2crypto ];
> +  # disabled as the only test implemented requires m2crypto, resulting in
> +  #   undefined symbol: PyFile_Check
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A pure python implementation of the Android ADB and Fastboot protocols";
> +    homepage = https://github.com/google/python-adb;

Do you have an idea where the `adb-homeassistant` repository really is? Is it just a specific commit of `adb`?
