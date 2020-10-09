From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Icecream support
Date: Fri, 09 Oct 2020 21:39:16 +0000
Message-ID: <84324.rc502682585@nixpkgs.nixlore.dev>
In-Reply-To: <84324.patch.733181d7664c@nixpkgs.nixlore.dev>
References: <84324@nixpkgs.nixlore.dev> <84324.patch.733181d7664c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84324#discussion_r502682585
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/icecream/daemon.nix b/nixos/modules/services/networking/icecream/daemon.nix
> @@ -0,0 +1,162 @@
> [...]
> +      serviceConfig = {
> +        ExecStart = concatStringsSep " " ([
> +          "${getBin cfg.package}/bin/iceccd"
> +          "-b ${cfg.baseDir}"
> +          "${toString cfg.nice}"
> +        ]
> +        ++ optional (cfg.schedulerHost != null) "-s ${cfg.schedulerHost}"
> +        ++ optional (cfg.netName != null) "-n ${cfg.netName}"

To prevent escaping issues, all these arguments should be defined on their own and then joined with `lib.escapeShellArgs`, so:
```suggestion
        ExecStart = escapeShellArgs ([
          "${getBin cfg.package}/bin/iceccd"
          "-b" cfg.baseDir
          (toString cfg.nice)
        ]
        ++ optionals (cfg.schedulerHost != null) [ "-s" cfg.schedulerHost ]
        ++ optionals (cfg.netName != null) [ "-n" cfg.netName ]
```

And so on

Same for icecream
