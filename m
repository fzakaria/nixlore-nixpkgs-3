From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-bad: disable zbar by default
Date: Sat, 11 Apr 2020 19:12:07 +0000
Message-ID: <84956.rc407099981@nixpkgs.nixlore.dev>
In-Reply-To: <84956.rc407098026@nixpkgs.nixlore.dev>
References: <84956@nixpkgs.nixlore.dev> <84956.rc407098026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84956#discussion_r407099981
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnome-keysign/default.nix b/pkgs/tools/security/gnome-keysign/default.nix
> @@ -53,7 +53,7 @@ python3.pkgs.buildPythonApplication rec {
>      gst_all_1.gstreamer
>      gst_all_1.gst-plugins-base
>      (gst_all_1.gst-plugins-good.override { gtkSupport = true; })
> -    gst_all_1.gst-plugins-bad # for zbar plug-in
> +    (gst_all_1.gst-plugins-bad.override { enableZbar = true; })# for zbar plug-in

I think I already formatted it. Using `nixpkgs-fmt` master I do not see any changes in this expression.
