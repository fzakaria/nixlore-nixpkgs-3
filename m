From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unit: add service unit and update package
Date: Tue, 05 Mar 2019 04:55:03 +0000
Message-ID: <56423.rc262347169@nixpkgs.nixlore.dev>
In-Reply-To: <56423.rc262250800@nixpkgs.nixlore.dev>
References: <56423@nixpkgs.nixlore.dev> <56423.rc262250800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56423#discussion_r262347169
X-GitHub-Login: Izorkin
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

https://github.com/nginx/unit/blob/master/pkg/rpm/rpmbuild/SOURCES/unit.service#L18 - here also indicated "simple"
