From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] Replace Network-interfaces.target
Date: Sun, 02 Oct 2016 14:58:59 +0000
Message-ID: <18491.rc81471282@nixpkgs.nixlore.dev>
In-Reply-To: <18491.rc81470907@nixpkgs.nixlore.dev>
References: <18491@nixpkgs.nixlore.dev> <18491.rc81470907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18491#discussion_r81471282
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/monit.nix b/nixos/modules/services/monitoring/monit.nix
> @@ -36,11 +36,16 @@ in
>      ];
>  
>      systemd.services.monit = {
> -      description = "Monit system watcher";
> -      after = [ "network-interfaces.target" ];
> +      description = "Pro-active monitoring utility for unix systems";

Sorry, I don't understand the problem? Is it that it doesn't mention the name of the unit being started?
