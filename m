From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add video recording to NixOS VM tests
Date: Mon, 07 Sep 2020 12:03:58 +0000
Message-ID: <41165.rc484389663@nixpkgs.nixlore.dev>
In-Reply-To: <41165.rc479631381@nixpkgs.nixlore.dev>
References: <41165@nixpkgs.nixlore.dev> <41165.rc479631381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165#discussion_r484389663
X-GitHub-Login: aszlig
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

Note btw. that this is only the video encoder for the intermediate format, which is *not* used at runtime. So while passing the stack-allocated struct here would be faster, it isn't critical. Nevertheless, I'd like to refactor/rewrite the video encoder since there are a few other issues with the output formats.
