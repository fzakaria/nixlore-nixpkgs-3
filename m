From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add elastic beat shippers
Date: Sun, 26 Feb 2017 21:03:01 +0000
Message-ID: <23227.rc103116554@nixpkgs.nixlore.dev>
In-Reply-To: <23227.patch.4d08d1aa8f44@nixpkgs.nixlore.dev>
References: <23227@nixpkgs.nixlore.dev> <23227.patch.4d08d1aa8f44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23227#discussion_r103116554
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/logging/metricbeat/default.nix b/pkgs/misc/logging/metricbeat/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  # statically linked binary, no need to build anything
> +  dontBuild = true;
> +  doCheck = false;
> +
> +  # need to patch interpreter to be able to run on NixOS
> +  patchPhase = ''
> +    patchelf --interpreter $(cat $NIX_CC/nix-support/dynamic-linker) metricbeat
> +  '';

Why does this package need this but not the others? Shouldn't the default `fixupPhase` take care of that?
