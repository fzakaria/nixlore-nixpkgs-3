From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Thu, 09 Aug 2018 20:02:44 +0000
Message-ID: <44556.rc209060537@nixpkgs.nixlore.dev>
In-Reply-To: <44556.rc208997742@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev> <44556.rc208997742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#discussion_r209060537
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/certmgr.nix b/nixos/modules/services/security/certmgr.nix
> @@ -0,0 +1,194 @@
> [...]
> +      after = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      inherit preStart;
> +
> +      serviceConfig = {
> +        Restart = "always";
> +        RestartSec = "10s";
> +        ExecStart = "${pkgs.certmgr}/bin/certmgr -f ${certmgrYaml}";

Unfortunately it is not as simple as `DynamicUser`.. Ok.. I looked at the acme module, curious to see how it handles private key file-permissions, when running as non-root. Certmgr has to be able to issue certificates, and generate private keys for daemon A, B and C - each running with different users - and still private key files must be protected and readable for the exact daemon it is intended to only.

It looks like the acme module creates a systemd service for each cert, allowing for different users per cert. @Infinisil .. Do you think I should rewrite the certmgr module along the same lines, or do you have other suggestions?
