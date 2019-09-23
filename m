From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osxsnarf: init at 0.1.0
Date: Mon, 23 Sep 2019 16:36:38 +0000
Message-ID: <69304.rc327214946@nixpkgs.nixlore.dev>
In-Reply-To: <69304.patch.280b203e723a@nixpkgs.nixlore.dev>
References: <69304@nixpkgs.nixlore.dev> <69304.patch.280b203e723a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69304#discussion_r327214946
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/osxsnarf/default.nix b/pkgs/os-specific/darwin/osxsnarf/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A Plan 9-inspired way to share your OS X clipboard";
> +    homepage = https://github.com/eraserhd/osxsnarf;
> +    license = licenses.unlicense;
> +    platforms = platforms.darwin;
> +    maintainer = [ maintainers.eraserhd ];

```suggestion
    maintainers = [ maintainers.eraserhd ];
```
to fix:
```
evaluation aborted with the following error message: 'Failed to evaluate osxsnarf-0.1.0: «unknown-meta»: has an invalid meta attrset:
   - key 'maintainer' is unrecognized; expected one of: 
       ['available', 'badPlatforms', 'branch', 'broken', 'changelog', 'description', 'downloadPage', 'downloadURLRegexp', 'executables', 'homepage', 'hydraPlatforms', 'isBuildPythonPackage', 'isFcitxEngine', 'isGutenprint', 'isIbusEngine', 'knownVulnerabilities', 'license', 'longDescription', 'maintainers', 'name', 'outputsToInstall', 'platforms', 'position', 'priority', 'repositories', 'schedulingPriority', 'tag', 'tests', 'timeout', 'updateWalker', 'version']'
```
