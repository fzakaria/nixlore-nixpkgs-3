From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cloud-init: 0.7.6 -> 0.7.9 + module improvements
Date: Fri, 21 Apr 2017 08:53:40 +0000
Message-ID: <23024.rc112642328@nixpkgs.nixlore.dev>
In-Reply-To: <23024.rc109015773@nixpkgs.nixlore.dev>
References: <23024@nixpkgs.nixlore.dev> <23024.rc109015773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23024#discussion_r112642328
X-GitHub-Login: phile314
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

It definitely does work, but don't ask me why :-) Anyway, I will change it to use `prePatch`.
