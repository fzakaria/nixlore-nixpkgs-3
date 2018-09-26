From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rsyslogd & syslog-nd: fix broken module
Date: Wed, 26 Sep 2018 00:49:56 +0000
Message-ID: <47306.rc220398482@nixpkgs.nixlore.dev>
In-Reply-To: <47306.rc220103362@nixpkgs.nixlore.dev>
References: <47306@nixpkgs.nixlore.dev> <47306.rc220103362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47306#discussion_r220398482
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

After going through the examples I converted my file into a set of multiple tests, though I can't seem to run the tests interactively. What would you suggest as the most basic test file to look at which has multiple tests in it?
