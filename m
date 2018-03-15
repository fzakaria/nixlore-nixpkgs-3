From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init Limesuite, SoapySDR
Date: Thu, 15 Mar 2018 15:34:35 +0000
Message-ID: <37020.rc174827410@nixpkgs.nixlore.dev>
In-Reply-To: <37020.patch.0d03fe94000d@nixpkgs.nixlore.dev>
References: <37020@nixpkgs.nixlore.dev> <37020.patch.0d03fe94000d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37020#discussion_r174827410
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/soapysdr/default.nix b/pkgs/applications/misc/soapysdr/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release"
> +                 "-DUSE_PYTHON_CONFIG=ON"
> +                 "-DPYTHON_EXECUTABLE=${python2}/bin/python"
> +                 "-DPYTHON3_EXECUTABLE=${python3}/bin/python"
> +               ];
> +
> +  configurePhase = ''

Same as above. Defining `cmakeFlags` should be enough.
