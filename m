From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Named Data Networking (NDN) Tools
Date: Wed, 28 Jun 2017 14:30:11 +0000
Message-ID: <26923.rc124556787@nixpkgs.nixlore.dev>
In-Reply-To: <26923.patch.884593b3c727@nixpkgs.nixlore.dev>
References: <26923@nixpkgs.nixlore.dev> <26923.patch.884593b3c727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26923#discussion_r124556787
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ndn-cxx/default.nix b/pkgs/development/libraries/ndn-cxx/default.nix
> @@ -1,30 +1,36 @@
> [...]
>    '';
>    buildPhase = ''
>      ./waf
>    '';
> +  # To do battle with the tests, add --with-tests to the configure above. ~ C.
> +  doCheck = false;
> +  checkPhase = ''
> +    LDD_LIBRARY_PATH=build/ build/unit-tests

Don't you mean LD_LIBRARY_PATH?
