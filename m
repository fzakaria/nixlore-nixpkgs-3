From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Wed, 14 Aug 2019 21:54:43 +0000
Message-ID: <66601.rc314100583@nixpkgs.nixlore.dev>
In-Reply-To: <66601@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#discussion_r314100583
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -583,9 +585,38 @@ self: super:
> [...]
> +            sha256 = "177cgpz4w5b46p5pa81p9fnyzqvsb4ji7yfnbkb8n3clw3mpp9iz";
> +          })
> +
> +          (fetchpatch {
> +            url = "https://gitlab.freedesktop.org/xorg/xserver/commit/b4231d69028adc8123801a7552b40a15ea928d1b.patch";
> +            sha256 = "1qxwjs007jg4ahcvi0s52sq869l07ycd0qkjx1ckspiy1ab28j1m";
> +          })
> +        ];

Might also want to add https://gitlab.freedesktop.org/xorg/xserver/merge_requests/247 since I'm seeing other people bringing that in?
