From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] elk: 7.x -> 8.19.25 (elasticsearch, logstash, beats); drop journalbeat
Date: Mon, 05 Oct 2026 17:30:23 +0000
Message-ID: <525946.rc4186863458@nixpkgs.nixlore.dev>
In-Reply-To: <525946.patch.5ad31e6b0be2@nixpkgs.nixlore.dev>
References: <525946@nixpkgs.nixlore.dev> <525946.patch.5ad31e6b0be2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525946#discussion_r4186863458
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261005173023.kTslKMF7qXCgREiTJo7XafHyLGxJvv1lw4mtvR8WWjs@z>

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -313,6 +313,12 @@
>  - The `programs.dms-shell.enableVPN`, `enableDynamicTheming`, `enableAudioWavelength`, and `enableCalendarEvents` options have been removed. `matugen` and `cava` are now included in the default DMS environment and can be excluded with `programs.dms-shell.excludePackages`. Networking and calendar backends are configured separately.
>  - `programs.dms-shell` no longer enables `services.power-profiles-daemon` by default. Configure a power profile provider separately.
>  
> +- The Elastic stack (`elasticsearch`, `logstash`, and the beats: `auditbeat`, `filebeat`, `heartbeat`, `metricbeat`, `packetbeat`) has been updated from 7.17.x to 8.19.x. Elasticsearch does not support upgrading directly from 7.x to 9.x, so 8.x is shipped as a stepping stone for users who need to migrate their indices. The `ingest-attachment`, `repository-s3`, and `repository-gcs` plugins were merged into Elasticsearch core in 8.0 and no longer ship separately, so the corresponding `elasticsearchPlugins.*` attributes now throw.
> +
> +- `services.logstash` now runs logstash as the `logstash` system user, not as root, because logstash 8 refuses to run as root by default. The ownership of an existing `services.logstash.dataDir` changes to `logstash` at activation. If your pipelines read files that only root can read, give the service access with `systemd.services.logstash.serviceConfig.SupplementaryGroups`, or set `systemd.services.logstash.serviceConfig.User`.

If the user is expected to be able to change the user logstash runs as, it should be a configurable option in the module. (The default user also should only be created if it's used)
Having to use `lib.mkForce` for that is not a great API.
