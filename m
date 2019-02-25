From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus: support v2
Date: Mon, 25 Feb 2019 17:28:49 +0000
Message-ID: <56037.rc259934167@nixpkgs.nixlore.dev>
In-Reply-To: <56037.patch.020e024506ab@nixpkgs.nixlore.dev>
References: <56037@nixpkgs.nixlore.dev> <56037.patch.020e024506ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56037#discussion_r259934167
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -24,31 +26,101 @@ let
> [...]
> +        "-storage.local.path=${cfg.dataDir}/metrics"
> +        "-config.file=${prometheusYml}"
> +        "-web.listen-address=${cfg.listenAddress}"
> +        "-alertmanager.notification-queue-capacity=${toString cfg.alertmanagerNotificationQueueCapacity}"
> +        "-alertmanager.timeout=${toString cfg.alertmanagerTimeout}s"
> +        (optionalString (cfg.alertmanagerURL != []) "-alertmanager.url=${concatStringsSep "," cfg.alertmanagerURL}")
> +        (optionalString (cfg.webExternalUrl != null) "-web.external-url=${cfg.webExternalUrl}")
> +      ];

This can probably be simplified by not duplicating options that are used on both v1 and v2:

``` nix
{
  cmdlineArgs = cfg.extraFlags ++ [
    # ...
  ] ++ (if v1 then [ /* ... */ ] else [ /* ... */ ]);
}
```

It's probably just personal preference, but IMHO the expression currently looks heavier than it actually is.
