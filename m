From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Thu, 02 Jun 2022 18:57:18 +0000
Message-ID: <59211.rc888288213@nixpkgs.nixlore.dev>
In-Reply-To: <59211@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211#discussion_r888288213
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

```suggestion
          permissions."*" = "relay";
        };
        relay = {
```

This seems to have been changed to `relay` see [this commit](https://github.com/mautrix/whatsapp/commit/bb9a0f6528a0c5d2e81b3860da4ff58da33a9c52#diff-8b9ef9c277ec2256b84aab2ff2c3b778753ac96389c892c95847057365b66016)
