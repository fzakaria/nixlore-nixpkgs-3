From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fail2ban-dashboard: init at 0.6.5, add service module
Date: Thu, 09 Oct 2025 13:31:01 +0000
Message-ID: <429780.rc2416810815@nixpkgs.nixlore.dev>
In-Reply-To: <429780.patch.88d70c44e1b1@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev> <429780.patch.88d70c44e1b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780#discussion_r2416810815
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251009133101.bOx7hps6ciQDFlGfrWkyauf75TWDMXR_rNn-ntuIuGc@z>

> diff --git a/nixos/modules/services/security/fail2ban-dashboard.nix b/nixos/modules/services/security/fail2ban-dashboard.nix
> @@ -0,0 +1,100 @@
> [...]
> +        ];
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        RestrictSUIDSGID = true;
> +        RuntimeDirectory = "fail2ban-dashboard";
> +        RuntimeDirectoryMode = "0750";
> +        StateDirectory = "fail2ban-dashboard";
> +        StateDirectoryMode = "0750";

If you go through with moving the cache, I don't think this will be used anywhere either.
