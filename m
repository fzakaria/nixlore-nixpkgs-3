From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Tue, 06 Aug 2019 00:08:16 +0000
Message-ID: <65397.rc310837366@nixpkgs.nixlore.dev>
In-Reply-To: <65397.rc309770985@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.rc309770985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r310837366
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
> @@ -0,0 +1,524 @@
> [...]
> +  robotConfig = fqdn: domain: pkgs.writeText "${fqdn}-robot.conf" (configGenerator domain.settings);
> +
> +  transport = pkgs.writeText "transport.sympa" (concatStringsSep "\n" (flip map fqdns (domain: ''
> +    ${domain}                        error:User unknown in recipient table
> +    sympa@${domain}                  sympa:sympa@${domain}
> +    listmaster@${domain}             sympa:listmaster@${domain}
> +    bounce@${domain}                 sympabounce:sympa@${domain}
> +    abuse-feedback-report@${domain}  sympabounce:sympa@${domain}

They are taken directly from the installation guide. How would you make them customizable?
