From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dnsdist: init module
Date: Sun, 18 Mar 2018 08:42:45 +0000
Message-ID: <37289.rc175281425@nixpkgs.nixlore.dev>
In-Reply-To: <37289.patch.f515ca67f5b3@nixpkgs.nixlore.dev>
References: <37289@nixpkgs.nixlore.dev> <37289.patch.f515ca67f5b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37289#discussion_r175281425
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnsdist.nix b/nixos/modules/services/networking/dnsdist.nix
> @@ -0,0 +1,60 @@
> [...]
> +      serviceConfig = {
> +        Restart="on-failure";
> +        RestartSec="1";
> +        StartLimitInterval="0";
> +        PrivateTmp=true;
> +        PrivateDevices=true;
> +        CapabilityBoundingSet="CAP_NET_BIND_SERVICE CAP_SETGID CAP_SETUID";
> +        ExecStart = "${pkgs.dnsdist}/bin/dnsdist --uid=nobody --gid=nogroup --supervised --disable-syslog --config ${configFile}";

Can you look into systemd's `DynamicUser` instead of nobody? If we run every service as nobody the user separation is undermined.
