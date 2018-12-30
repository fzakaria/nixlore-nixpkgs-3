From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luakit: add HTTPS support
Date: Sun, 30 Dec 2018 04:37:36 +0000
Message-ID: <52865.rc244523988@nixpkgs.nixlore.dev>
In-Reply-To: <52865.patch.8d7b4bd5db50@nixpkgs.nixlore.dev>
References: <52865@nixpkgs.nixlore.dev> <52865.patch.8d7b4bd5db50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52865#discussion_r244523988
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/luakit/default.nix b/pkgs/applications/networking/browsers/luakit/default.nix
> @@ -27,7 +27,8 @@ in stdenv.mkDerivation rec {
>      gst_all_1.gstreamer gst_all_1.gst-plugins-base
>      gst_all_1.gst-plugins-good gst_all_1.gst-plugins-bad gst_all_1.gst-plugins-ugly
>      gst_all_1.gst-libav
> -                ];
> +    glib-networking

Can you add
```suggestion
    glib-networking # TLS support
```

So we can be clear on why it's there?
