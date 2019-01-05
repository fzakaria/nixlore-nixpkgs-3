From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soapysdr: fix modules-directory for extraPackages
Date: Sat, 05 Jan 2019 15:39:15 +0000
Message-ID: <53051.rc245480772@nixpkgs.nixlore.dev>
In-Reply-To: <53051.patch.bb5c86d4040c@nixpkgs.nixlore.dev>
References: <53051@nixpkgs.nixlore.dev> <53051.patch.bb5c86d4040c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53051#discussion_r245480772
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/soapysdr/default.nix b/pkgs/applications/misc/soapysdr/default.nix
> @@ -35,7 +35,7 @@ in stdenv.mkDerivation {
>      # Needed for at least the remote plugin server
>      for file in $out/bin/*; do
>          wrapProgram "$file" \
> -            --prefix SOAPY_SDR_PLUGIN_PATH : ${lib.makeSearchPath "lib/SoapySDR/modules0.6" extraPackages}
> +            --prefix SOAPY_SDR_PLUGIN_PATH : ${lib.makeSearchPath "lib/SoapySDR/modules0.7" extraPackages}

That should be future proof:
```suggestion
            --prefix SOAPY_SDR_PLUGIN_PATH : ${with lib; makeSearchPath ("lib/SoapySDR/modules" + versions.major version + "." + versions.minor version) extraPackages}
```
