From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] meguca: init at 2018-05-17
Date: Mon, 21 May 2018 10:26:52 +0000
Message-ID: <39482.rc189551583@nixpkgs.nixlore.dev>
In-Reply-To: <39482.patch.e2f1a0575686@nixpkgs.nixlore.dev>
References: <39482@nixpkgs.nixlore.dev> <39482.patch.e2f1a0575686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39482#discussion_r189551583
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/meguca.nix b/nixos/modules/services/web-servers/meguca.nix
> @@ -74,47 +80,56 @@ in
> [...]
> +${optionalString (cfg.sslCertificate != null) " -S ${cfg.sslCertificate}"}\
> +${optionalString (cfg.listenAddress != null) " -a ${cfg.listenAddress}"}\
> +${optionalString (cfg.cacheSize != null) " -c ${toString cfg.cacheSize}"}\
> +${optionalString (cfg.compressTraffic) " -g"}\
> +${optionalString (cfg.assumeReverseProxy) " -r"}\
> +${optionalString (cfg.httpsOnly) " -s"} start
> +rm -f /run/meguca/start
> +EOF

I think you accidentally dropped `ExecStart` from the service.
You can also use the `script` property instead of writing your own shell script.

```
script = ''
  exec ${pkgs.meguca}/bin/meguca -d "$(cat ${cfg.postgresArgsFile})"\
    ${optionalString (cfg.reverseProxy != null) " -R ${cfg.reverseProxy}"}\
    ${optionalString (cfg.sslCertificate != null) " -S ${cfg.sslCertificate}"}\
    ${optionalString (cfg.listenAddress != null) " -a ${cfg.listenAddress}"}\
    ${optionalString (cfg.cacheSize != null) " -c ${toString cfg.cacheSize}"}\
    ${optionalString (cfg.compressTraffic) " -g"}\
    ${optionalString (cfg.assumeReverseProxy) " -r"}\
    ${optionalString (cfg.httpsOnly) " -s"} start
'';
```

It works the same way `preStart` works.
