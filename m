From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/audiobookshelf: harden systemd service
Date: Tue, 29 Dec 2026 04:13:55 +0000
Message-ID: <608527.rc5081794827@nixpkgs.nixlore.dev>
In-Reply-To: <608527.patch.a1b414278bac@nixpkgs.nixlore.dev>
References: <608527@nixpkgs.nixlore.dev> <608527.patch.a1b414278bac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608527#discussion_r5081794827
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229041355.LFfwa7vThuoERJdUokqBenY38d7xWGnk_CsTAjSRlGs@z>

> diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
> @@ -54,14 +50,12 @@
>    - Rebuild existing containers with `--ssh` to authorize the new key, and update scripts that read the key from the old path `/tmp/extra-container-ssh`.
>    - Before rebuilding a container that set `extra.enableSSH = true` and was built without `--ssh`, check it for unknown keys as described in the [changelog](https://github.com/extra-container/extra-container/blob/v1.1.0/CHANGELOG.md).
>  
> +- The [audiobookshelf](#opt-services.audiobookshelf.enable) systemd service has been security hardened. If you are storing/accessing data in `/home`, you will need to adjust the `ProtectHome=` option.

```suggestion
- The [audiobookshelf](#opt-services.audiobookshelf.enable) systemd service has been security hardened. If you are storing/accessing data in `/home`, you will need to set `systemd.services.audiobookshelf.serviceConfig.ProtectHome = false` in your config otherwise audiobookshelf will silently fail to access any data.
```
