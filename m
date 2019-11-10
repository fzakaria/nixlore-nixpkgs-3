From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad: python2 -> python3
Date: Sun, 10 Nov 2019 08:56:07 +0000
Message-ID: <72813.rc344479719@nixpkgs.nixlore.dev>
In-Reply-To: <72813.rc344475060@nixpkgs.nixlore.dev>
References: <72813@nixpkgs.nixlore.dev> <72813.rc344475060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72813#discussion_r344479719
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -103,11 +94,17 @@ in stdenv.mkDerivation rec {
>      done
>    '';
>  
> +# GSETTINGS_SCHEMAS_PATH includes gtk twice, so wrapProgram with ${wxGTK.gtk} is used instead of wrapGApp
> +# since wrapGApp needs most of these set explicitly anyway (with dontWrapGApps = true;), lets not depend on it
>    preFixup = ''
>      buildPythonPath "$out $pythonPath"
>      gappsWrapperArgs+=(--set PYTHONPATH "$program_PYTHONPATH")

ok, fixed [here](https://github.com/Evils-Devils/nixpkgs/commit/500a1bf8715073263535101442d6109ca758aea7)
also had to wrap pcbnew, otherwise python doesn't work if you run it directly
