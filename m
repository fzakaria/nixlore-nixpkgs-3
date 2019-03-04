From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unit: add service unit and update package
Date: Mon, 04 Mar 2019 21:30:14 +0000
Message-ID: <56423.rc262251228@nixpkgs.nixlore.dev>
In-Reply-To: <56423.patch.42a99b1be295@nixpkgs.nixlore.dev>
References: <56423@nixpkgs.nixlore.dev> <56423.patch.42a99b1be295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56423#discussion_r262251228
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/unit/default.nix b/nixos/modules/services/web-servers/unit/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +        test -f /run/unit/control.unit.sock || rm -f /run/unit/control.unit.sock
> +      '';
> +      postStart = ''
> +        curl -X PUT --data-binary @${configFile} --unix-socket /run/unit/control.unit.sock http://localhost/config
> +      '';
> +      serviceConfig = {
> +        Type = "simple";
> +        PIDFile = "/run/unit/unit.pid";

`unitd` apparently has a `--no-daemon` option. Running in the foreground is preferred in NixOS, so you should use that instead (-> no need for pid file)
