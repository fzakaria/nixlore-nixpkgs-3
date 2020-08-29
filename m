From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add video recording to NixOS VM tests
Date: Sat, 29 Aug 2020 09:39:32 +0000
Message-ID: <41165.rc479631381@nixpkgs.nixlore.dev>
In-Reply-To: <41165.patch.725d2b08925c@nixpkgs.nixlore.dev>
References: <41165@nixpkgs.nixlore.dev> <41165.patch.725d2b08925c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165#discussion_r479631381
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/encode-video.c b/pkgs/applications/virtualization/qemu/encode-video.c
> @@ -0,0 +1,737 @@
> [...]
> + *
> + * <<Op:8, X:32, Y:32, W:32, H:32, Time:64>>
> + *
> + * The actual data length is determined by the given bytes per pixel
> + * and the width and height of the update packet, which is also saved
> + * into the returned struct.
> + */
> +static struct packet_update *parse_update(gzFile ifile, uint8_t bpp)

wouldn't parse_update and parse_switch be safer (because you don't need to do resource management yourself) and faster (because we need less heap calls) if you either returned such a struct by value or took the struct buffer as a pointer output parameter for this function?
