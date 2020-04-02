From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rgp: init at 1.7.0.29
Date: Thu, 02 Apr 2020 09:29:43 +0000
Message-ID: <79343.rc402176725@nixpkgs.nixlore.dev>
In-Reply-To: <79343.patch.e275ae1d9398@nixpkgs.nixlore.dev>
References: <79343@nixpkgs.nixlore.dev> <79343.patch.e275ae1d9398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79343#discussion_r402176725
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rgp/default.nix b/pkgs/development/tools/rgp/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    for prog in RadeonGPUProfiler RadeonDeveloperPanel RadeonDeveloperService RadeonDeveloperServiceCLI; do
> +      # makeWrapper is needed so that executables are started from the opt
> +      # directory, where qt.conf is
> +      makeWrapper \
> +        $out/opt/rgp/$prog \
> +        $out/bin/$prog
> +    done
> +    runtimeDependencies="$out/opt/rgp $out/opt/rgp/qt"

Also I have not tested I think this should be an array.

```suggestion
    runtimeDependencies+=("$out/opt/rgp" "$out/opt/rgp/qt")
```
