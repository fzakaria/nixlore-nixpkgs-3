From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add video recording to NixOS VM tests
Date: Sat, 29 Aug 2020 09:23:13 +0000
Message-ID: <41165.rc479630081@nixpkgs.nixlore.dev>
In-Reply-To: <41165.patch.725d2b08925c@nixpkgs.nixlore.dev>
References: <41165@nixpkgs.nixlore.dev> <41165.patch.725d2b08925c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165#discussion_r479630081
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/encode-video.c b/pkgs/applications/virtualization/qemu/encode-video.c
> @@ -0,0 +1,737 @@
> [...]
> + * or implicitly).
> + */
> +static bool convert_endian(void *data, size_t len, uint8_t bpp)
> +{
> +    const uint16_t endian_test = 1;
> +
> +    if (*(uint8_t*)&endian_test == 0)
> +        return true;

couldn't we simply use ntoh/hton functions from arpa/inet.h to have functions that simply do the right thing on the right hosts platforms?
