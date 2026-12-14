From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: QTEE minkipc stack
Date: Mon, 14 Dec 2026 20:59:50 +0000
Message-ID: <602453.rc4920142226@nixpkgs.nixlore.dev>
In-Reply-To: <602453.patch.1c3d14dee771@nixpkgs.nixlore.dev>
References: <602453@nixpkgs.nixlore.dev> <602453.patch.1c3d14dee771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602453#discussion_r4920142226
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214205950.jphf9OLjwxEY2wehQm3anWbB-PKbv_JMXAuR6iSIMCg@z>

> diff --git a/nixos/modules/services/hardware/minkipc.nix b/nixos/modules/services/hardware/minkipc.nix
> @@ -0,0 +1,109 @@
> [...]
> +    clientPackage = mkPackageOption pkgs "qcomtee" {
> +      extraDescription = "Installed alongside MinkIPC to provide QTEE client libraries and diagnostics.";
> +    };
> +
> +    extraPackages = mkOption {
> +      type = types.listOf types.package;
> +      default = [ ];
> +      description = "Additional client or diagnostic packages to install.";

This is kept mostly for testing utils like xtest_qtee (however, xtest doesn't pass any of built-in tests because of inexistence of test TAs, and qualcomm's upstream `qtee-tas` package provides only TAs signed by **test keys**, which release QTEE rejects to load)
