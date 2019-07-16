From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ZFS: Adding ZED configuration options
Date: Tue, 16 Jul 2019 16:41:40 +0000
Message-ID: <64306.rc304011062@nixpkgs.nixlore.dev>
In-Reply-To: <64306.patch.3d5daa99deff@nixpkgs.nixlore.dev>
References: <64306@nixpkgs.nixlore.dev> <64306.patch.3d5daa99deff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64306#discussion_r304011062
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -90,6 +91,202 @@ let
> [...]
> +      # If ZED_SYSLOG_SUBCLASS_INCLUDE is set, only subclasses
> +      # matching the pattern are logged. Use the pipe symbol (|)
> +      # or shell wildcards (*, ?) to match multiple subclasses.
> +      # Otherwise, if ZED_SYSLOG_SUBCLASS_EXCLUDE is set, the
> +      # matching subclasses are excluded from logging.
> +      #ZED_SYSLOG_SUBCLASS_INCLUDE="checksum|scrub_*|vdev.*"
> +      #ZED_SYSLOG_SUBCLASS_EXCLUDE="statechange|config_*|history_event"
> +    ''

I'd like to see this as a more general option as an abstraction, something like
```nix
{
  options.services.zfs.zed.settings = mkOption {
    type = with types; attrsOf (nullOr (either str (either int bool)));
    # ...
  };
}
```
, leaning towards NixOS/rfcs#42, then people can override these settings and add ones not supported by the module.

Then you can move these definitions into the `config` section of the module like this:

```nix
{
  services.zfs.zed.settings = {
    ZED_DEBUG_LOG = mkDefault cfgZED.debugLog;
    ZED_EMAIL_ADDR = mkDefault (concatStringsSep " " cfgZED.email.addresses);
    # ...
  };
}
```

And the config file gets generated only from this `settings` option (where `null` values mean that it won't get set, which simplifies things and makes sense).
