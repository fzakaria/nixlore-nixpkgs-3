From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Thu, 02 May 2019 09:14:35 +0000
Message-ID: <59211.rc280340524@nixpkgs.nixlore.dev>
In-Reply-To: <59211.rc280283658@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev> <59211.rc280283658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211#discussion_r280340524
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-whatsapp.nix b/nixos/modules/services/misc/mautrix-whatsapp.nix
> @@ -0,0 +1,96 @@
> [...]
> +            displayname_template = "{{if .Notify}}{{.Notify}}{{else}}{{.Jid}}{{end}} (WA)";
> +            command_prefix = "!wa";
> +            permissions = {
> +              "@example:matrix.org" = 100;
> +            };
> +          };
> +          logging = {
> +            directory = "/var/lib/mautrix-whatsapp/logs";

related https://github.com/tulir/mautrix-appservice-go/issues/8
