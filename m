From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Sun, 24 Jan 2021 15:10:40 +0000
Message-ID: <59211.rc563306262@nixpkgs.nixlore.dev>
In-Reply-To: <59211.r574939770@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev> <59211.r574939770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211#discussion_r563306262
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-whatsapp.nix b/nixos/modules/services/misc/mautrix-whatsapp.nix
> @@ -0,0 +1,95 @@
> [...]
> +          };
> +          logging = {
> +            directory = "/var/lib/mautrix-whatsapp/logs";
> +            file_name_format = "{{.Date}}-{{.Index}}.log";
> +            file_date_format = "\"2006-01-02\"";
> +            file_mode = 384;
> +            timestamp_format = "Jan _2, 2006 15:04:05";
> +            print_level = "debug";

```suggestion
            print_level = "error";
```
