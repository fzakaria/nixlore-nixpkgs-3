From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: enable vaapi/hw-accel
Date: Mon, 18 Mar 2019 07:54:33 +0000
Message-ID: <57837.rc266324072@nixpkgs.nixlore.dev>
In-Reply-To: <57837.rc266317848@nixpkgs.nixlore.dev>
References: <57837@nixpkgs.nixlore.dev> <57837.rc266317848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57837#discussion_r266324072
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/upstream-info.nix b/pkgs/applications/networking/browsers/chromium/upstream-info.nix
> @@ -6,9 +6,9 @@
> [...]
>    };
>    dev = {
> -    sha256 = "19fwzxnsd1parqghv4b2mif3cj1k1m5hzqnjsnglkgv6xnqny98g";
> -    sha256bin64 = "1aag76dgcnwga1q4jdgm3ziqvxs1qvrsyqfd7bbsi7axz6qi135v";
> -    version = "74.0.3724.8";
> +    sha256 = "0kwpy0d3zcb6cf2g32sm6rgw2np6jdgq7d4jxjvm58xv1g9xb49c";
> +    sha256bin64 = "1qb3mls2ln5pzg83yalvmwzjzzi058w7zxna7l2gzvnbrd9m97w7";
> +    version = "74.0.3729.6";

In the context of a PR it's better not to mix in incidental stuff. It's all about the review process. A reviewer (amongst other things) will read through the diff and ask themselves the same question for every hunk: "What's the purpose of this change?"

When I read a version update mixed in with a feature implementation, my answer to that question will be: "The feature must depend on that version". This didn't make any sense for this version update, so I asked ..
