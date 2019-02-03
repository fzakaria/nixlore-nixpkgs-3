From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/coredns: init
Date: Sun, 03 Feb 2019 19:33:27 +0000
Message-ID: <54931.rc253315760@nixpkgs.nixlore.dev>
In-Reply-To: <54931.patch.488ce53e5831@nixpkgs.nixlore.dev>
References: <54931@nixpkgs.nixlore.dev> <54931.patch.488ce53e5831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54931#discussion_r253315760
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/coredns.nix b/nixos/modules/services/networking/coredns.nix
> @@ -0,0 +1,59 @@
> [...]
> +        LimitNPROC = 512;
> +        LimitNOFILE = 1048576;
> +        CapabilityBoundingSet = "cap_net_bind_service";
> +        AmbientCapabilities = "cap_net_bind_service";
> +        NoNewPrivileges = true;
> +        User = "coredns";
> +        Group = "coredns";
> +        ExecStart = "${cfg.package.bin}/bin/coredns -conf=${configFile}";

Use `getBin cfg.package` instead, then it will fallback to the `out` output if `bin` doesn't exist.
