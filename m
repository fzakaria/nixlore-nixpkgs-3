From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Replace simp-le with lego and support DNS-01 challenge
Date: Mon, 13 Jan 2020 09:53:45 +0000
Message-ID: <77578.rc365716444@nixpkgs.nixlore.dev>
In-Reply-To: <77578.rc365712450@nixpkgs.nixlore.dev>
References: <77578@nixpkgs.nixlore.dev> <77578.rc365712450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77578#discussion_r365716444
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -233,18 +279,36 @@ in
> [...]
>                      StateDirectoryMode = rights;
> -                    WorkingDirectory = "/var/lib/${lpath}";
> -                    ExecStart = "${pkgs.simp_le}/bin/simp_le ${escapeShellArgs cmdline}";
> +                    WorkingDirectory = spath;
> +                    # Only try loading the credentialsFile if the dns challenge is enabled
> +                    EnvironmentFile = if data.dnsProvider != null then data.credentialsFile else null;
> +                    ExecStart = pkgs.writeScript "acme-start" ''
> +                      #!${pkgs.runtimeShell} -e

Does not look like it does: https://github.com/go-acme/lego/issues/216
