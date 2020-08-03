From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] real_time_config_quick_scan: init at unstable-2020-01-16
Date: Mon, 03 Aug 2020 18:53:00 +0000
Message-ID: <78998.rc464600653@nixpkgs.nixlore.dev>
In-Reply-To: <78998.patch.f2e529a167c7@nixpkgs.nixlore.dev>
References: <78998@nixpkgs.nixlore.dev> <78998.patch.f2e529a167c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78998#discussion_r464600653
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/real_time_config_quick_scan/default.nix b/pkgs/applications/audio/real_time_config_quick_scan/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/share/doc
> +    # Install Script Files:
> +    # *.pm files
> +    for i in *.pm; do

It would be also nice if you asked upstream to add an installation script so that distros do not need to write code like this:

https://src.fedoraproject.org/rpms/realTimeConfigQuickScan/blob/30c2ded31bfa26cd861d67fc32379484c1e1d58a/f/realTimeConfigQuickScan.spec#_43

https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=realtimeconfigquickscan-git&id=e9339a57f0e79ebb3526a5aae73040a11acea9fa#n25

It could be a simple makefile or maybe one of the things suggested in https://perlmaven.com/makefile-pl-of-module-install
