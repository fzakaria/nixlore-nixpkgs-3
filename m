From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unit: add service unit and update package
Date: Wed, 06 Mar 2019 15:03:43 +0000
Message-ID: <56423.rc262980364@nixpkgs.nixlore.dev>
In-Reply-To: <56423.rc262975256@nixpkgs.nixlore.dev>
References: <56423@nixpkgs.nixlore.dev> <56423.rc262975256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56423#discussion_r262980364
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/unit/default.nix b/nixos/modules/services/web-servers/unit/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +        curl -X PUT --data-binary '@${configFile}' --unix-socket '/run/unit/control.unit.sock' 'http://localhost/config'
> +      '';
> +      serviceConfig = {
> +        ExecStart = ''
> +          ${cfg.package}/bin/unitd --control 'unix:/run/unit/control.unit.sock' --pid '/run/unit/unit.pid' \
> +                                   --log '${cfg.logDir}/unit.log' --state '${cfg.stateDir}' --no-daemon \
> +                                   --user 'nobody' --group 'nogroup'
> +        '';

Currently the nginx nnit requires running from root privileges :(
source code - https://github.com/nginx/unit/blob/master/src/nxt_process.c#L139-L146
