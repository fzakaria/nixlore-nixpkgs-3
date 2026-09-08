From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fail2ban-dashboard: init at 0.6.5, add service module
Date: Tue, 08 Sep 2026 15:07:52 +0000
Message-ID: <429780.rc3959354806@nixpkgs.nixlore.dev>
In-Reply-To: <429780.patch.88d70c44e1b1@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev> <429780.patch.88d70c44e1b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780#discussion_r3959354806
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260908150752.bt43L5J4Il0ZUxSq2-eOiH57yH-XjiHjOsIGHZu5pE0@z>

> diff --git a/nixos/modules/services/security/fail2ban-dashboard.nix b/nixos/modules/services/security/fail2ban-dashboard.nix
> @@ -0,0 +1,100 @@
> [...]
> +          "AF_INET6"
> +          "AF_UNIX"
> +        ];
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        RestrictSUIDSGID = true;
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = [ "@system-service" ];

```suggestion
        SystemCallFilter = [ "@system-service" ];
        
        SocketBindDeny = "any";
        SocketBindAllow = let
          portOf = addr: lib.head (builtins.match "^.*:([0-9]+)$" addr);
        in
          [ "tcp:${portOf cfg.settings.address}" ]
          ++ lib.optional cfg.settings.metrics "tcp:${portOf cfg.settings.metrics-address}";
```
