From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus-mail-exporter: init at 2019-07-14, add module and test
Date: Mon, 29 Jul 2019 23:31:03 +0000
Message-ID: <65582.rc308478664@nixpkgs.nixlore.dev>
In-Reply-To: <65582.rc308477755@nixpkgs.nixlore.dev>
References: <65582@nixpkgs.nixlore.dev> <65582.rc308477755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65582#discussion_r308478664
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
> @@ -188,6 +188,42 @@ let
> [...]
> +      };
> +      metricProvider = {
> +        services.postfix.enable = true;
> +        systemd.services.prometheus-mail-exporter = {
> +          after = [ "postfix.service" ];
> +          requires = [ "postfix.service" ];
> +          preStart = ''
> +            cd /var/spool/mail && mkdir -p mailexporter/new

The exporter needs filesystem access to read the received test mails. This section is just to make sure that the mail directory exists before the exporter starts in the test.
