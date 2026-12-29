From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] retroarch: 1.22.2 -> 1.22.2-unstable-2026-12-28, add darwin support
Date: Tue, 29 Dec 2026 14:00:31 +0000
Message-ID: <608778.rc5086672085@nixpkgs.nixlore.dev>
In-Reply-To: <608778.patch.830d234e8e3e@nixpkgs.nixlore.dev>
References: <608778@nixpkgs.nixlore.dev> <608778.patch.830d234e8e3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608778#discussion_r5086672085
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229140031.PMa2ZkDahescEHCMA6jN5SFarlBfkoQiTDvLWXtLFHE@z>

> diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
> @@ -42,6 +42,9 @@
>    The `i7` command no longer exists upstream; use `inform7` to compile projects and `inblorb` to package releases.
>    See the [upstream release notes](https://github.com/ganelson/inform/releases/tag/v10.1.2).
> 
> +- `libretro` cores no longer include a `retroarch-<core>` launcher, and the `includeRetroArch` option has been removed.
> +  Use `retroarch.withCores (cores: [ cores.mgba ])` instead, or run `${lib.getExe retroarch-bare} -L ${libretro.mgba}/lib/retroarch/cores/${libretro.mgba.coreFilename}`.

Could we expose this as a `passthru.standalone` or something? This way in case someone really just wants to quickly test a core without wrapping it first it would be easier, and we could also use it in Kodi.
