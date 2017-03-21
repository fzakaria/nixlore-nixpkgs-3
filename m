From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs.autoScrub service: init
Date: Tue, 21 Mar 2017 01:39:01 +0000
Message-ID: <23396.rc107056720@nixpkgs.nixlore.dev>
In-Reply-To: <23396.patch.7566b36259f5@nixpkgs.nixlore.dev>
References: <23396@nixpkgs.nixlore.dev> <23396.patch.7566b36259f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23396#discussion_r107056720
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -217,6 +219,37 @@ in
> [...]
> +      interval = mkOption {
> +        default = "Sun, 02:00";
> +        type = types.str;
> +        example = "daily";
> +        description = ''
> +          Systemd calendar expression when to scrub ZFS pools. See
> +          <citerefentry><refentrytitle>systemd.time</refentrytitle>
> +          <manvolnum>5</manvolnum></citerefentry>.

Should the `systemd.time` man-page be in section 5? My NixOS installation has it in section 7.
