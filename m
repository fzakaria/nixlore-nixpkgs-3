From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rsyslogd & syslog-nd: fix broken module
Date: Tue, 25 Sep 2018 08:35:24 +0000
Message-ID: <47306.rc220103362@nixpkgs.nixlore.dev>
In-Reply-To: <47306.patch.ea6d6d051d26@nixpkgs.nixlore.dev>
References: <47306@nixpkgs.nixlore.dev> <47306.patch.ea6d6d051d26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47306#discussion_r220103362
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rsyslogd.nix b/nixos/tests/rsyslogd.nix
> @@ -0,0 +1,27 @@
> [...]
> +      { services.rsyslogd.enable = true;
> +        services.journald.forwardToSyslog = false;
> +      };
> +
> +    machine2 =
> +      { config, pkgs, ... }:
> +      { services.rsyslogd.enable = true;
> +      };

I would rather make two test, so the tests can be started independently.
