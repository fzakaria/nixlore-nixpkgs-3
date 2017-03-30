From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cloud-init: 0.7.6 -> 0.7.9 + module improvements
Date: Thu, 30 Mar 2017 19:28:31 +0000
Message-ID: <23024.rc109015773@nixpkgs.nixlore.dev>
In-Reply-To: <23024.patch.27e05f98fc37@nixpkgs.nixlore.dev>
References: <23024@nixpkgs.nixlore.dev> <23024.patch.27e05f98fc37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23024#discussion_r109015773
X-GitHub-Login: FRidh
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

you call the patchPhase again from within the patchPhase?
