From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add video recording to NixOS VM tests
Date: Sat, 29 Aug 2020 09:27:57 +0000
Message-ID: <41165.rc479630483@nixpkgs.nixlore.dev>
In-Reply-To: <41165.patch.725d2b08925c@nixpkgs.nixlore.dev>
References: <41165@nixpkgs.nixlore.dev> <41165.patch.725d2b08925c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165#discussion_r479630483
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/encode-video.c b/pkgs/applications/virtualization/qemu/encode-video.c
> @@ -0,0 +1,737 @@
> [...]
> +        fprintf(stderr, "Unable to allocate packet_switch: %s\n",
> +                strerror(errno));
> +        is_error = true;
> +        free(buf);
> +        return NULL;
> +    }
> +
> +    memcpy(&out->width,  buf,     4);

some `sizeof` instead of raw numbers would be nice to see here
