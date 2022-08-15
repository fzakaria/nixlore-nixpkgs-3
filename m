From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/languagetool-http: added services.languageToolHttp option
Date: Mon, 15 Aug 2022 11:35:22 +0000
Message-ID: <84115.rc945642874@nixpkgs.nixlore.dev>
In-Reply-To: <84115.rc944408895@nixpkgs.nixlore.dev>
References: <84115@nixpkgs.nixlore.dev> <84115.rc944408895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84115#discussion_r945642874
X-GitHub-Login: CRTified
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

`BindReadOnlyPaths=` did not work for me, with the same result:
```
Exception in thread "main" java.lang.RuntimeException: LanguageModel directory not found or is not a directory: "/var/lib/languagetool/languageModel"
```

But I now noticed the problem: TOML is the wrong format, the configuration is actually a Java properties file, similar to what [minecraft `server.properties`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/games/minecraft-server.nix#L18-L23) does. Comparing the outputs configurations, the main difference is the **absence of quotations**. So obviously, the path `"/var/lib/...` will not exist, because it tries to open the (relative) directory `./"/var/lib/...`.

With this change in mind, `BindReadOnlyPaths` works - actually, no additional configuration is needed at all with the current state of this PR, i.e. with `DynamicUser=true`.
