From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/languagetool-http: added services.languageToolHttp option
Date: Sun, 14 Aug 2022 17:58:57 +0000
Message-ID: <84115.rc945323668@nixpkgs.nixlore.dev>
In-Reply-To: <84115.rc944408895@nixpkgs.nixlore.dev>
References: <84115@nixpkgs.nixlore.dev> <84115.rc944408895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84115#discussion_r945323668
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/languagetool.nix b/nixos/modules/services/web-apps/languagetool.nix
> @@ -0,0 +1,73 @@
> [...]
> +        User = "langtool";
> +        Group = "langtool";
> +        Type = "simple";
> +        ExecStart = "${pkgs.languagetool}/bin/languagetool-http-server ${cli.toGNUCommandLineShell {} cfg.args}";
> +        PrivateTmp = true;
> +        NoNewPrivileges = true;
> +        PrivateDevices = true;
> +        PrivateMounts = true;

I would ask you, as I do not use that functionality, what would be a good interface.

In the interim, have you tried [BindReadOnlyPaths=](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#BindPaths=)?
