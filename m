From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Thu, 02 Jun 2022 19:18:42 +0000
Message-ID: <59211.rc888303721@nixpkgs.nixlore.dev>
In-Reply-To: <59211.rc888288213@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev> <59211.rc888288213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211#discussion_r888303721
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-whatsapp.nix b/nixos/modules/services/misc/mautrix-whatsapp.nix
> @@ -0,0 +1,131 @@
> [...]
> +        };
> +        bridge = {
> +          username_template = "whatsapp_{{.}}";
> +          displayname_template = "{{if .Notify}}{{.Notify}}{{else}}{{.Jid}}{{end}}";
> +          command_prefix = "!wa";
> +          permissions."*" = "relaybot";
> +        };
> +        relaybot = {

`relay` should also be inside `bridge`. This also raises a bigger problem: invalid configurations are silently ignored.
