From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Google cloud sdk pythonenv
Date: Mon, 09 Sep 2019 09:00:16 +0000
Message-ID: <68348.rc322132643@nixpkgs.nixlore.dev>
In-Reply-To: <68348.rc322130858@nixpkgs.nixlore.dev>
References: <68348@nixpkgs.nixlore.dev> <68348.rc322130858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68348#discussion_r322132643
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/google-cloud-sdk/default.nix b/pkgs/tools/admin/google-cloud-sdk/default.nix
> @@ -53,8 +53,8 @@ in stdenv.mkDerivation rec {
>          programPath="$out/google-cloud-sdk/bin/$program"
>          binaryPath="$out/bin/$program"
>          wrapProgram "$programPath" \
> -            --set CLOUDSDK_PYTHON "${python}/bin/python" \
> -            --prefix PYTHONPATH : "${pythonPath}"
> +            --set CLOUDSDK_PYTHON "${pythonEnv}/bin/python" \
> +            --prefix PYTHONPATH : "${pythonEnv}/${python.sitePackages}"

Their wrapper does a bunch of mangling with the execution environment. I can try with out it. I need some feedback from the actual users of the tool to see if it still works afterwards.
