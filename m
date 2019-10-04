From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvswitch: better integration with systemd
Date: Fri, 04 Oct 2019 09:26:46 +0000
Message-ID: <53033.rc331415045@nixpkgs.nixlore.dev>
In-Reply-To: <53033.patch.cd3597b48649@nixpkgs.nixlore.dev>
References: <53033@nixpkgs.nixlore.dev> <53033.patch.cd3597b48649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53033#discussion_r331415045
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/openvswitch.nix b/nixos/modules/virtualisation/openvswitch.nix
> @@ -129,6 +129,8 @@ in {
>          PIDFile = "/run/openvswitch/ovs-vswitchd.pid";
>          # Use service type 'forking' to correctly determine when vswitchd is ready.
>          Type = "forking";
> +        Restart = "always";

Would `on-failure` also work here?

```suggestion
        Restart = "on-failure";
```
