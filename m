From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MythTV 29.1 -> 30.0
Date: Sat, 26 Oct 2019 01:21:39 +0000
Message-ID: <71002.rc339280140@nixpkgs.nixlore.dev>
In-Reply-To: <71002.r307503475@nixpkgs.nixlore.dev>
References: <71002@nixpkgs.nixlore.dev> <71002.r307503475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71002#discussion_r339280140
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mythtv/patches/fix-os-detection.patch b/pkgs/applications/video/mythtv/patches/fix-os-detection.patch
> @@ -0,0 +1,12 @@
> [...]
> ++++ b/configure	2019-10-25 19:29:19.948540422 +0200
> +@@ -6645,8 +6645,7 @@
> +         case $target_os in
> +             linux)
> +                 # Bah. Suse linux doesn't have xnvctrl.
> +-                . /etc/os-release
> +-                case $ID in
> ++                case nix in

not sure how i feel about this one
