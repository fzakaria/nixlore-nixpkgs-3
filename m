From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] init pythonPackages.firetv for home-assistant
Date: Mon, 25 Feb 2019 08:22:24 +0000
Message-ID: <56324.rc259715132@nixpkgs.nixlore.dev>
In-Reply-To: <56324.rc259646481@nixpkgs.nixlore.dev>
References: <56324@nixpkgs.nixlore.dev> <56324.rc259646481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56324#discussion_r259715132
X-GitHub-Login: makefu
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

According to https://github.com/JeffLIrion/python-adb/commit/5949bf432307cbba7128e84d7bc6add7f054a078 the branch of JeffLlrion is the one used for `adb-homeassistant`
