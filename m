From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Named Data Networking (NDN) Tools
Date: Wed, 28 Jun 2017 15:55:18 +0000
Message-ID: <26923.rc124581543@nixpkgs.nixlore.dev>
In-Reply-To: <26923.rc124556787@nixpkgs.nixlore.dev>
References: <26923@nixpkgs.nixlore.dev> <26923.rc124556787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26923#discussion_r124581543
X-GitHub-Login: MostAwesomeDude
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

Yes. Fixed. The tests still don't pass, of course.
