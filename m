From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs.autoScrub service: init
Date: Tue, 21 Mar 2017 07:25:18 +0000
Message-ID: <23396.rc107087182@nixpkgs.nixlore.dev>
In-Reply-To: <23396.rc107056720@nixpkgs.nixlore.dev>
References: <23396@nixpkgs.nixlore.dev> <23396.rc107056720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23396#discussion_r107087182
X-GitHub-Login: fpletz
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

Oops, that's correct. Will fix, thanks!
