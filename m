From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] userborn: 1.0.1 -> 1.1.0
Date: Tue, 29 Dec 2026 17:31:54 +0000
Message-ID: <608279.rc5088964882@nixpkgs.nixlore.dev>
In-Reply-To: <608279.patch.dead56797183@nixpkgs.nixlore.dev>
References: <608279@nixpkgs.nixlore.dev> <608279.patch.dead56797183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608279#discussion_r5088964882
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -12,6 +12,15 @@ let
> [...]
> +      min = config.security.loginDefs.settings.UID_MIN;
> +      max = config.security.loginDefs.settings.UID_MAX;
> +    };
> +    normalGidRange = {
> +      min = config.security.loginDefs.settings.GID_MIN;
> +      max = config.security.loginDefs.settings.GID_MAX;
> +    };
> +

I believe this addition has caused a fair bit of churn on my machines. Userborn is failing because of old defunct user accounts getting assigned subuid ranges that overlap valid current accounts:

```
warning: the following units failed: userborn.service
× userborn.service - Manage Users and Groups
     Loaded: loaded (/etc/systemd/system/userborn.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Tue 2026-12-29 17:27:07 UTC; 579ms ago
   Duration: 1month 2w 4d 22h 56min 1.759s
 Invocation: 8a1d113a32184326bf5d8e2ce893e100
    Process: 111935 ExecStartPre=/nix/store/a6yqhqrjkgcml7c2ywy9dbym626nyqci-coreutils-9.12/bin/mkdir -p /var/lib/nixos (code=exited, status=0/SUCCESS)
    Process: 111937 ExecStartPre=/nix/store/9dphfy20ibkgk8baz8dy3fs4x7zx3q9w-util-linux-2.42.4-bin/bin/umount /var/lib/nixos/group (code=exited, status=32)
    Process: 111939 ExecStartPre=/nix/store/9dphfy20ibkgk8baz8dy3fs4x7zx3q9w-util-linux-2.42.4-bin/bin/umount /var/lib/nixos/passwd (code=exited, status=32)
    Process: 111941 ExecStartPre=/nix/store/9dphfy20ibkgk8baz8dy3fs4x7zx3q9w-util-linux-2.42.4-bin/bin/umount /var/lib/nixos/shadow (code=exited, status=32)
    Process: 111943 ExecStartPre=/nix/store/9dphfy20ibkgk8baz8dy3fs4x7zx3q9w-util-linux-2.42.4-bin/bin/umount /var/lib/nixos/subuid (code=exited, status=32)
    Process: 111945 ExecStartPre=/nix/store/9dphfy20ibkgk8baz8dy3fs4x7zx3q9w-util-linux-2.42.4-bin/bin/umount /var/lib/nixos/subgid (code=exited, status=32)
    Process: 111947 ExecStart=/nix/store/4k60biawis1r8wrhfjv3i4s47isgs8pf-userborn-1.1.0/bin/userborn /nix/store/0d2rkqbgry3xcjx58ki3w55hgnvi0l6x-userborn.json /var/lib/nixos (code=exited, status=1/FAILURE)
   Main PID: 111947 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 0B read, 16K written
   Mem peak: 2.4M
        CPU: 165ms
Dec 29 17:27:07 brontes userborn[111947]: Locking account for user matt...
Dec 29 17:27:07 brontes userborn[111947]: Locking account for user nginx...
Dec 29 17:27:07 brontes userborn[111947]: Locking account for user node-exporter...
Dec 29 17:27:07 brontes userborn[111947]: Locking account for user promtail...
Dec 29 17:27:07 brontes userborn[111947]: Locking account for user systemd-journal-gateway...
Dec 29 17:27:07 brontes userborn[111947]: Locking account for user systemd-timesync...
Dec 29 17:27:07 brontes userborn[111947]: Refusing to write /etc/subuid and /etc/subgid: subuid: range mjm:100000:65536 overlaps nixos:100000:65536. One user's unprivileged containers may access the other's. Fix the explicit subUidRanges/subGidRanges in your config or edit /etc/subuid manually.
Dec 29 17:27:07 brontes systemd[1]: userborn.service: Main process exited, code=exited, status=1/FAILURE
Dec 29 17:27:07 brontes systemd[1]: userborn.service: Failed with result 'exit-code'.
Dec 29 17:27:07 brontes systemd[1]: Failed to start Manage Users and Groups.
```

Here it's producing a /etc/subuid that gives the same range to mjm and nixos. The nixos user is old from first setting up this RPi machine. I had checked the subuid file before applying the update to this machine, and only mjm was in there. nixos got added by the update.
