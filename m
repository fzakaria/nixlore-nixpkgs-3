From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firehol: init at 3.1.4, iprange: init at 1.0.3
Date: Fri, 08 Sep 2017 18:07:44 +0000
Message-ID: <29125.rc137854547@nixpkgs.nixlore.dev>
In-Reply-To: <29125.patch.2316f16ac0dc@nixpkgs.nixlore.dev>
References: <29125@nixpkgs.nixlore.dev> <29125.patch.2316f16ac0dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29125#discussion_r137854547
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fireqos.nix b/nixos/modules/services/networking/fireqos.nix
> @@ -0,0 +1,49 @@
> [...]
> +    systemd.services.fireqos = {
> +      description = "FireQOS";
> +      after = [ "network.target" ];
> +      serviceConfig = {
> +        Type = "oneshot";
> +        RemainAfterExit = true;
> +        ExecStart = "${pkgs.firehol}/bin/fireqos start ${fireqosConfig}";
> +        ExecStop = "${pkgs.firehol}/bin/fireqos stop; ${pkgs.firehol}/bin/fireqos clear_all_qos";

This is not a shell. you can not run two commands by using `;`.
Try something like:

```
ExecStop = [
  "${pkgs.firehol}/bin/fireqos stop" 
  "${pkgs.firehol}/bin/fireqos clear_all_qos"
];
```
