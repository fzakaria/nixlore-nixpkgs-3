From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Mon, 25 Jan 2021 05:49:09 +0000
Message-ID: <59211.rc563475888@nixpkgs.nixlore.dev>
In-Reply-To: <59211.rc563306262@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev> <59211.rc563306262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211#discussion_r563475888
X-GitHub-Login: peterhoeg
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

I would recommend info as that's normally the default logging level.
