From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rsyslogd & syslog-nd: fix broken module
Date: Thu, 11 Oct 2018 23:05:16 +0000
Message-ID: <47306.rc224630494@nixpkgs.nixlore.dev>
In-Reply-To: <47306.patch.4fafd8d0cb2f@nixpkgs.nixlore.dev>
References: <47306@nixpkgs.nixlore.dev> <47306.patch.4fafd8d0cb2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47306#discussion_r224630494
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -587,6 +587,14 @@ in
>        '';
>      };
>  
> +    services.journald.forwardToSyslog = mkOption {
> +      default = (if config.services.rsyslogd.enable || config.services.syslog-ng.enable then true else false);

Please drop the if statement, `config.services.rsyslogd.enable || config.services.syslog-ng.enable` is enough here.

Also, please set a `defaultText` to the string of the expression of `default` so the manual won't have to be rebuilt if this value changes.
