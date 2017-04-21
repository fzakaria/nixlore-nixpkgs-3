From: "alexandergall" <alexandergall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cloud-init: 0.7.6 -> 0.7.9 + module improvements
Date: Fri, 21 Apr 2017 08:02:46 +0000
Message-ID: <23024.rc112630781@nixpkgs.nixlore.dev>
In-Reply-To: <23024.rc109015773@nixpkgs.nixlore.dev>
References: <23024@nixpkgs.nixlore.dev> <23024.rc109015773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23024#discussion_r112630781
X-GitHub-Login: alexandergall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/cloud-init/default.nix b/pkgs/tools/virtualization/cloud-init/default.nix
> @@ -19,15 +20,17 @@ in pythonPackages.buildPythonApplication rec {
>        --replace /etc $out/etc \
>        --replace /lib/systemd $out/lib/systemd \
>        --replace 'self.init_system = ""' 'self.init_system = "systemd"'
> +
> +    patchPhase

Why wouldn't it? It does work AFAICT (my understanding is that this will simply call the original `patchPhase` script, won't it?). But `prePatch` is probably cleaner.
