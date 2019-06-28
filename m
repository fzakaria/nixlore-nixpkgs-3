From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/loki: add module and test
Date: Fri, 28 Jun 2019 14:30:36 +0000
Message-ID: <63877.rc298618952@nixpkgs.nixlore.dev>
In-Reply-To: <63877.rc298411792@nixpkgs.nixlore.dev>
References: <63877@nixpkgs.nixlore.dev> <63877.rc298411792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63877#discussion_r298618952
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/loki.nix b/nixos/modules/services/monitoring/loki.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +      serviceConfig = let
> +        conf = if cfg.configFile == null
> +               then prettyJSON cfg.configuration
> +               else cfg.configFile;
> +      in
> +      {
> +        ExecStart = "${pkgs.grafana-loki}/bin/loki --config.file ${conf} ${concatStringsSep " " cfg.extraFlags}";

In addition to your suggested change, I updated the option `extraFlags` to include a hint about the escaping, because this is, even though it would seem to make sense to use this more often, quite unusual in nixpkgs:

```diff
@@ -58,8 +59,10 @@ in {
     extraFlags = mkOption {
       type = types.listOf types.str;
       default = [];
+      example = literalExample [ "--server.http-listen-port=3101" ];
       description = ''
-        Specify additional command line flags that are passed to Loki.
+        Specify a list of additional command line flags,
+        which get escaped and are then passed to Loki.
       '';
     };
   };
```

The semantics are a little different now, because with `concatStringsSep` you could for example specify a custom flag like
```
extraFlags = [ "-some-flag value" ];
```
Which would just work as expected. If you specify it the same way and run it through `escapeShellArgs`, the parameter will be passed as `'-some-flag value'`. This breaks the previously known behaviour and throws the following error:
```
flag provided but not defined: -some-flag value
```

I think with the added hint and example this should be fine, thanks for the suggestion :+1:
