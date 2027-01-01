From: "agowa" <agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monero: tighten the sandbox
Date: Fri, 01 Jan 2027 19:30:54 +0000
Message-ID: <596832.rc5118491134@nixpkgs.nixlore.dev>
In-Reply-To: <596832.rc5019274401@nixpkgs.nixlore.dev>
References: <596832@nixpkgs.nixlore.dev> <596832.rc5019274401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596832#discussion_r5118491134
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101193054.rGqauxGPZtzwrBRiWCJFKgDr1bl6K126srixxzUlAMY@z>

> diff --git a/nixos/modules/services/networking/monero.nix b/nixos/modules/services/networking/monero.nix
> @@ -301,46 +344,109 @@ in
> [...]
> -        StateDirectory = lib.mkIf (lib.strings.hasPrefix "/var/lib/" cfg.dataDir) (
> -          lib.strings.removePrefix "/var/lib/" cfg.dataDir
> -        );
> -        ReadWritePaths = lib.mkIf (!(lib.strings.hasPrefix "/var/lib/" cfg.dataDir)) [ cfg.dataDir ];
> +        StateDirectory = lib.mkIf dataDirInVarLib (lib.strings.removePrefix "/var/lib/" cfg.dataDir);
> +        ReadWritePaths = lib.mkIf (!dataDirInVarLib) [ cfg.dataDir ];
>          WorkingDirectory = "${cfg.dataDir}";
> +

Well but the goal is to abstract things. Otherwise we could just remove all of this and tell people to write their own .service unit entirely as "those have little value to someone that knows how systemd works."

I'll leave this one in for now. esp. because little value is still better than nothing. Or do you have a concrete suggestion for how to improve this?

(For me this also serves as self-documenting. So that it is clear that it is not needed when someone else looks at it down the lines)

What I wanted to say with this comment is that the `lib.mkDefault ""` is intentional and has effect instead of being an empty placeholder. Esp. to people not that familiar with systemd it otherwise looks like some hardening is still missing...
