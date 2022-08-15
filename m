From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/languagetool-http: added services.languageToolHttp option
Date: Mon, 15 Aug 2022 12:01:15 +0000
Message-ID: <84115.rc945658406@nixpkgs.nixlore.dev>
In-Reply-To: <84115.patch.bcd463ce85cf@nixpkgs.nixlore.dev>
References: <84115@nixpkgs.nixlore.dev> <84115.patch.bcd463ce85cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84115#discussion_r945658406
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/languagetool.nix b/nixos/modules/services/web-apps/languagetool.nix
> @@ -0,0 +1,67 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    services.languageToolHttp.args = {
> +      allow-origin = mkIf cfg.allowBrowserPluginAccess (mkDefault "*");
> +      config = format.generate "LanguageTool.cfg" cfg.settings;
> +      public = mkIf cfg.public "";

Note that the documentation says the following:
```
  --allow-origin [ORIGIN] set the Access-Control-Allow-Origin header in the HTTP response,
                         used for direct (non-proxy) JavaScript-based access from browsers.
                         Example: --allow-origin "https://my-website.org"
                         Don't set a parameter for `*`, i.e. access from all websites.
```

But also note that using `mkDefault ""` will cause `Allow-Origin` to be empty.

`toGNUCommandLineShell` *should* translate bools to flags:
```
nix-repl> lib.cli.toGNUCommandLineShell {} {foo = true;}               
"'--foo'"
```
but I wasn't able to make it work here.
