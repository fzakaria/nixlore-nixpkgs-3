From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add video recording to NixOS VM tests
Date: Mon, 07 Sep 2020 12:17:20 +0000
Message-ID: <41165.rc484396100@nixpkgs.nixlore.dev>
In-Reply-To: <41165.rc479630081@nixpkgs.nixlore.dev>
References: <41165@nixpkgs.nixlore.dev> <41165.rc479630081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165#discussion_r484396100
X-GitHub-Login: aszlig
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

The reason why I didn't use `htons`/`htonl` was because it would recurse the whole frame even if we didn't need to convert anything.
