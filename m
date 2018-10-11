From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rsyslogd & syslog-nd: fix broken module
Date: Thu, 11 Oct 2018 00:22:14 +0000
Message-ID: <47306.rc224281454@nixpkgs.nixlore.dev>
In-Reply-To: <47306.rc220103362@nixpkgs.nixlore.dev>
References: <47306@nixpkgs.nixlore.dev> <47306.rc220103362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47306#discussion_r224281454
X-GitHub-Login: aanderse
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

@Mic92 Thanks for all your help. I understand this now. Unfortunately have just been held up on issue #47522. If you had any thoughts please let me know.
