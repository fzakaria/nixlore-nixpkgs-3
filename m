From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add video recording to NixOS VM tests
Date: Mon, 07 Sep 2020 11:49:23 +0000
Message-ID: <41165.rc484382650@nixpkgs.nixlore.dev>
In-Reply-To: <41165.rc479630483@nixpkgs.nixlore.dev>
References: <41165@nixpkgs.nixlore.dev> <41165.rc479630483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165#discussion_r484382650
X-GitHub-Login: aszlig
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

You're right, I thought this was apparent due to the Erlang bitstring above.
