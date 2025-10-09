From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fail2ban-dashboard: init at 0.6.5, add service module
Date: Thu, 09 Oct 2025 13:26:52 +0000
Message-ID: <429780.rc2416797654@nixpkgs.nixlore.dev>
In-Reply-To: <429780.patch.c93224d0bc9f@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev> <429780.patch.c93224d0bc9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780#discussion_r2416797654
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251009132652.rN6qRjCLWniRFt9ZkKgnJfGKfFVAH4HNbrSR7K8UA3M@z>

> diff --git a/nixos/modules/services/security/fail2ban-dashboard.nix b/nixos/modules/services/security/fail2ban-dashboard.nix
> @@ -0,0 +1,100 @@
> [...]
> +          "AF_INET"
> +          "AF_INET6"
> +        ];
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        RestrictSUIDSGID = true;
> +        RuntimeDirectory = "fail2ban-dashboard";
> +        RuntimeDirectoryMode = "0750";

This doesn't seem to be used anywhere: https://github.com/search?q=repo%3Awebishdev%2Ffail2ban-dashboard%20%2Frun&type=code
