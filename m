From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] next: Fix #74258
Date: Fri, 03 Jan 2020 10:28:28 +0000
Message-ID: <74265.rc362763515@nixpkgs.nixlore.dev>
In-Reply-To: <74265.patch.417d6354c8d6@nixpkgs.nixlore.dev>
References: <74265@nixpkgs.nixlore.dev> <74265.patch.417d6354c8d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74265#discussion_r362763515
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/next/next-gtk-webkit.nix b/pkgs/applications/networking/browsers/next/next-gtk-webkit.nix
> @@ -0,0 +1,50 @@
> [...]
> +    gtk3
> +    webkitgtk
> +    gst_all_1.gst-plugins-base
> +    gst_all_1.gstreamer
> +  ];
> +
> +  makeFlags = [
> +    "gtk-webkit"

This should be in `buildFlags`.
