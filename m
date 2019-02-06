From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove cloud-init from the Openstack image configuration
Date: Wed, 06 Feb 2019 13:35:14 +0000
Message-ID: <54800.rc254271529@nixpkgs.nixlore.dev>
In-Reply-To: <54800.rc254099275@nixpkgs.nixlore.dev>
References: <54800@nixpkgs.nixlore.dev> <54800.rc254099275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54800#discussion_r254271529
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/openstack-config.nix b/nixos/modules/virtualisation/openstack-config.nix
> @@ -0,0 +1,72 @@
> [...]
> +      path = [ pkgs.wget ];
> +      description = "Fetch Metadata on startup";
> +      wantedBy = [ "multi-user.target" ];
> +      before = [ "apply-ec2-data.service" "amazon-init.service"];
> +      wants = [ "network-online.target" ];
> +      after = [ "network-online.target" ];
> +      script =
> +        ''

As discussed, I've moved the script in a shared file.
