From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hover: init at 0.43.0
Date: Sat, 15 Feb 2020 05:18:53 +0000
Message-ID: <80075.rc379739321@nixpkgs.nixlore.dev>
In-Reply-To: <80075.patch.9b2b4afeafbd@nixpkgs.nixlore.dev>
References: <80075@nixpkgs.nixlore.dev> <80075.patch.9b2b4afeafbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80075#discussion_r379739321
X-GitHub-Login: jonringer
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

```suggestion
```

```
evaluation aborted with the following error message: 'Failed to evaluate hover-unstable-2020-01-23: «unknown-meta»: has an invalid meta attrset:
        - key 'preBuildPhases' is unrecognized; expected one of: 
           ['available', 'badPlatforms', 'branch', 'broken', 'changelog', 'description', 'downloadPage', 'downloadURLRegexp', 'executables', 'homepage', 'hydraPlatforms', 'isBuildPythonPackage', 'isFcitxEngine', 'isGutenprint', 'isIbusEngine', 'knownVulnerabilities', 'license', 'longDescription', 'maintainers', 'name', 'outputsToInstall', 'platforms', 'position', 'priority', 'repositories', 'schedulingPriority', 'tag', 'tests', 'timeout', 'updateWalker', 'version']'
```
