From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unit: add service unit and update package
Date: Mon, 04 Mar 2019 21:29:09 +0000
Message-ID: <56423.rc262250800@nixpkgs.nixlore.dev>
In-Reply-To: <56423.patch.42a99b1be295@nixpkgs.nixlore.dev>
References: <56423@nixpkgs.nixlore.dev> <56423.patch.42a99b1be295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56423#discussion_r262250800
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/unit/default.nix b/nixos/modules/services/web-servers/unit/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +      preStart = ''
> +        test -f /run/unit/control.unit.sock || rm -f /run/unit/control.unit.sock
> +      '';
> +      postStart = ''
> +        curl -X PUT --data-binary @${configFile} --unix-socket /run/unit/control.unit.sock http://localhost/config
> +      '';
> +      serviceConfig = {
> +        Type = "simple";

`simple` is the default, so no need to set it.
