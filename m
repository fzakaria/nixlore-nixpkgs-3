From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Linux 5.6 compatibility
Date: Sun, 05 Apr 2020 12:00:40 +0000
Message-ID: <84303.rc403691793@nixpkgs.nixlore.dev>
In-Reply-To: <84303.patch.3b3654729f56@nixpkgs.nixlore.dev>
References: <84303@nixpkgs.nixlore.dev> <84303.patch.3b3654729f56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84303#discussion_r403691793
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -170,28 +173,38 @@ let
> [...]
> +      # $ git checkout zfs-0.8.3
> +      # $ git log --oneline --grep='Linux 5.6 compat' master
> +      # (...cherry-pick, fix conflicts...)
> +      # $ git format-patch -o ~/src/nixpkgs/pkgs/os-specific/linux/zfs zfs-0.8.3
> +      ./0001-Linux-5.6-compat-struct-proc_ops.patch
> +      ./0002-Linux-5.6-compat-timestamp_truncate.patch
> +      ./0003-Linux-5.6-compat-ktime_get_raw_ts64.patch
> +      ./0004-Linux-5.6-compat-time_t.patch

Any chance any of these can be pulled using `fetchpatch`?
