From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: validate ssh configs during build
Date: Tue, 02 Apr 2019 12:19:06 +0000
Message-ID: <58718.rc271272445@nixpkgs.nixlore.dev>
In-Reply-To: <58718.rc271171815@nixpkgs.nixlore.dev>
References: <58718@nixpkgs.nixlore.dev> <58718.rc271171815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58718#discussion_r271272445
X-GitHub-Login: Ma27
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

That's indeed a good point! How about adding a another option `services.openssh.validationPackage` that defaults to `cfg.package`, but can be modified when cross-building? Another option would be to simply allow turning the validation off I guess.
