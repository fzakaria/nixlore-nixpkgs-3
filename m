From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvswitch: better integration with systemd
Date: Fri, 22 Feb 2019 11:07:43 +0000
Message-ID: <53033.rc259299985@nixpkgs.nixlore.dev>
In-Reply-To: <53033.rc259260600@nixpkgs.nixlore.dev>
References: <53033@nixpkgs.nixlore.dev> <53033.rc259260600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53033#discussion_r259299985
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -503,6 +528,23 @@ in
> [...]
> +            example = [ "OpenFlow10" "OpenFlow13" "OpenFlow14" ];
> +            default = [ "OpenFlow13" ];
> +            description = ''
> +              Supported versions to enable on this switch.
> +            '';
> +          };
> +
> +          # openFlowVersion = mkOption {

Ok. If you keep this option please update the description so people understand the difference between the two.
