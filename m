From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hover: init at 0.43.0
Date: Sat, 15 Feb 2020 12:58:39 +0000
Message-ID: <80075.rc379830097@nixpkgs.nixlore.dev>
In-Reply-To: <80075.rc379739321@nixpkgs.nixlore.dev>
References: <80075@nixpkgs.nixlore.dev> <80075.rc379739321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80075#discussion_r379830097
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hover/default.nix b/pkgs/development/tools/hover/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    cp -r assets $out/share/assets
> +    chmod -R a+rx $out/share/assets
> +
> +    wrapProgram "$out/bin/hover" --prefix LD_LIBRARY_PATH : ${stdenv.lib.makeLibraryPath [ glfw libX11 libXcursor libXinerama libXrandr libXxf86vm libXi libGL]}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +  preBuildPhases = ["preBuildPhase"];

Sorry, I pushed to check the darwin in CI, is there any way to nix-build for darwin to check if derivation is compilling?
