From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/tomcat: allow verbatim config override
Date: Sat, 24 Feb 2018 13:27:55 +0000
Message-ID: <35443.rc170421219@nixpkgs.nixlore.dev>
In-Reply-To: <35443.patch.a7ac4fd9c1e0@nixpkgs.nixlore.dev>
References: <35443@nixpkgs.nixlore.dev> <35443.patch.a7ac4fd9c1e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35443#discussion_r170421219
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/tomcat.nix b/nixos/modules/services/web-servers/tomcat.nix
> @@ -36,42 +32,76 @@ in
> [...]
> +        default = [];
> +        type = types.listOf types.path;
> +        description = "Extra configuration files to pull into the tomcat conf directory";
> +      };
> +
> +      environment = mkOption {
> +        default = null;
> +        example = "/etc/nixos/tomcat-environment";

A file of environment variables is not the nicest interface. Instead it should be a list of strings:

```
extraEnvironment = mkOption {
   type = types.listOf types.str;
   # ...
};
# ...
systemd.servies.tomcat.serviceConfig = {
  Environment = [
    # ...
   ] ++ extraEnvironment;
};
```

if somebody needs a file, it is always possible to set this manually outside the module: `systemd.servies.tomcat.serviceConfig.EnvironmentFile`
Or use nix to split a file in lines..
