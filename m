From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Request For Testing] pkgs: libpulseaudio -> libcardiacarrest; nixos: override when running PA daemon
Date: Tue, 13 Mar 2018 15:28:43 +0000
Message-ID: <36881.rc174175177@nixpkgs.nixlore.dev>
In-Reply-To: <36881.patch.7a29afdd0013@nixpkgs.nixlore.dev>
References: <36881@nixpkgs.nixlore.dev> <36881.patch.7a29afdd0013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36881#discussion_r174175177
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
> @@ -228,6 +228,9 @@ in {
>            source = writeText "libao.conf" "default_driver=pulse"; }
>        ];
>  
> +      environment.sessionVariables.LD_LIBRARY_PATH =
> +        [ "${getLib overriddenPackage}/lib" ];

I don't think using `LD_LIBRARY_PATH` is a good idea for achieving this. In systemd jobs and when the environment gets cleared/filtered (like with `sudo`), `LD_LIBRARY_PATH` won't be inherited and has to be set manually.

Have you explored a solution like mesa-drivers in `/run/opengl-drivers`? The problem with that approach is that NixOS will be needed for PA-based applications. Maybe the RUNPATH can be patched so they will fall back to `libcardiacarrest`?
