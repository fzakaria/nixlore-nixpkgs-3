From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/spacecookie: init
Date: Fri, 06 Dec 2019 21:32:41 +0000
Message-ID: <75103.rc355039575@nixpkgs.nixlore.dev>
In-Reply-To: <75103.rc354917030@nixpkgs.nixlore.dev>
References: <75103@nixpkgs.nixlore.dev> <75103.rc354917030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75103#discussion_r355039575
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/spacecookie.nix b/nixos/modules/services/networking/spacecookie.nix
> @@ -0,0 +1,89 @@
> [...]
> +        ExecStart = "${pkgs.haskellPackages.spacecookie}/bin/spacecookie ${configFile}";
> +        FileDescriptorStoreMax = 1;
> +        StandardError = "journal";
> +        NotifyAccess = "main";
> +      };
> +    };
> +
> +    users.users = optionalAttrs (cfg.user == defaultUser) (singleton {

Done!
