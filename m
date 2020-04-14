From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/httpd: modernize module standards
Date: Tue, 14 Apr 2020 00:18:35 +0000
Message-ID: <85043.rc407792630@nixpkgs.nixlore.dev>
In-Reply-To: <85043.rc407352424@nixpkgs.nixlore.dev>
References: <85043@nixpkgs.nixlore.dev> <85043.rc407352424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85043#discussion_r407792630
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
> @@ -724,14 +728,15 @@ in
>            ExecStart = "@${pkg}/bin/httpd httpd -f ${httpdConf}";

Ah... yes, easy mistake to make. You were thinking of `+`, not `@`.

https://www.freedesktop.org/software/systemd/man/systemd.service.html
> If the executable path is prefixed with "@", the second specified token will be passed as "argv[0]" to the executed process (instead of the actual filename), followed by the further arguments specified.

Not running as `root` :+1:
