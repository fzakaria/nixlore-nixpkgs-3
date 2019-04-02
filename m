From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: validate ssh configs during build
Date: Tue, 02 Apr 2019 07:50:59 +0000
Message-ID: <58718.rc271171815@nixpkgs.nixlore.dev>
In-Reply-To: <58718.patch.00a52224997a@nixpkgs.nixlore.dev>
References: <58718@nixpkgs.nixlore.dev> <58718.patch.00a52224997a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58718#discussion_r271171815
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -4,6 +4,15 @@ with lib;
> [...]
> 
> +  sshconf = pkgs.runCommand "sshd.conf-validated" { } ''
> +    cat >$out <<EOL
> +    ${cfg.extraConfig}
> +    EOL
> +
> +    ${cfgc.package}/bin/ssh-keygen -f mock-hostkey -N ""
> +    ${cfgc.package}/bin/sshd -t -f $out -h mock-hostkey

There are probably other modules doing the same but it just occurred to me that this will sadly not work if you cross-compile a NixOS system as these commands are to be executed at build time. Not sure if we are even able to get the correct binaries for the build platform given that the openssh package to use at runtime is configurable as a NixOS option.
