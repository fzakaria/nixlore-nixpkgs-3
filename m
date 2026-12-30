From: "Wekuz" <Wekuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] unpackerr: 0.16.1 -> 1.1.1, nixos/unpackerr: configure via environment variables
Date: Wed, 30 Dec 2026 16:18:54 +0000
Message-ID: <581672.rc5100351950@nixpkgs.nixlore.dev>
In-Reply-To: <581672.patch.f8c005a10756@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev> <581672.patch.f8c005a10756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672#discussion_r5100351950
X-GitHub-Login: Wekuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230161854.gc2dK08whiL6QBGQvbDAVSj1jvGyv-4b85p2W7b9gD8@z>

> diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
> @@ -135,6 +128,10 @@
>  
>  - The `services.ocis` module and the `ocis_5-bin` package have been removed because they are outdated and no longer maintained in Nixpkgs.
>  
> +- `services.unpackerr` now passes [](#opt-services.unpackerr.settings) as `UN_*` environment variables, which take precedence over the config file saved by Unpackerr's new web UI.
> +  Rename `passwords`, `exclude_paths`, and `wait_extensions` to `password`, `exclude_path`, and `wait_extension`, respectively, and set [](#opt-services.unpackerr.logDir) instead of `log_file`.
> +  Unpackerr 1.1 removed the top-level `delete_delay`; set it on each Servarr instance instead.

I think it should include the link to the upstream upgrading announcement/guide: https://unpackerr.zip/docs/install/upgrading.
It would enable people to read the changes themselves, as your release notes don't go that deep and see what they would need to change in their configs. Additionally your release notes don't mention the removal of folders.interval / UN_FOLDERS_INTERVAL.
