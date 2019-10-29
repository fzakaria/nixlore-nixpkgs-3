From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanoid: add package, NixOS module and test
Date: Tue, 29 Oct 2019 19:53:17 +0000
Message-ID: <72060.rc340292218@nixpkgs.nixlore.dev>
In-Reply-To: <72060.patch.7684537e3336@nixpkgs.nixlore.dev>
References: <72060@nixpkgs.nixlore.dev> <72060.patch.7684537e3336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72060#discussion_r340292218
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -0,0 +1,129 @@
> [...]
> +    # Implementation
> +
> +    config = mkIf cfg.enable {
> +      systemd.services.syncoid = {
> +        description = "Syncoid ZFS synchronization service";
> +        script = concatMapStringsSep "\n" (c: ''
> +          ${pkgs.sanoid}/bin/syncoid \
> +            ${optionalString c.useDefaultArguments cfg.defaultArguments} \

With all arguments as list items you can do something like
```nix
''
  syncoid ${escapeShellArgs (
    [
      (optional c.recursive "-r")
      # ...
    ] ++ c.extraArguments)}
''
```
