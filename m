From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Wed, 20 Oct 2021 04:01:47 +0000
Message-ID: <85039.rc732398526@nixpkgs.nixlore.dev>
In-Reply-To: <85039.rc732082494@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev> <85039.rc732082494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#discussion_r732398526
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/rasdaemon.nix b/nixos/modules/services/hardware/rasdaemon.nix
> @@ -0,0 +1,171 @@
> [...]
> +      ++ optionals (cfg.testing) [
> +        # edac_core and amd64_edac should get loaded automatically
> +        # i7core_edac may not be, and may not be required, but should load successfully
> +        "edac_core"
> +        "amd64_edac"
> +        "i7core_edac"
> +        "mce-inject"
> +        "aer-inject"

Build an OS from this PR, enabled rasdaemon. TL;DR: it seems to work :partying_face: . On my 4.19 kernel, I get a couple of journal errors for missing RAS subsystems:

```
Oct 19 20:28:29 iris rasdaemon[4116]: Can't get traces from devlink:devlink_health_report
...
Oct 19 20:28:29 iris rasdaemon[4116]: rasdaemon: Can't get ras:memory_failure_event traces. Perhaps this feature is not supported on your system.
Oct 19 20:28:29 iris rasdaemon[4116]: rasdaemon: Can't get traces from ras:memory_failure_event
Oct 19 20:28:29 iris rasdaemon[4116]: Can't get traces from ras:memory_failure_event
```

Additionally, enabling testing doesn't work for me (see sibling comment).

Still testing:
 - Fix for testing=true breaking
 - Running a 5.10 kernel to see if the missing subsystem errors go away.
