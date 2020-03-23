From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP gnomeExtensions.text-translator: init at unstable-2020-02-25
Date: Mon, 23 Mar 2020 08:57:07 +0000
Message-ID: <81079.rc396294478@nixpkgs.nixlore.dev>
In-Reply-To: <81079.patch.87c5830367c6@nixpkgs.nixlore.dev>
References: <81079@nixpkgs.nixlore.dev> <81079.patch.87c5830367c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81079#discussion_r396294478
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/text-translator/default.nix b/pkgs/desktops/gnome-3/extensions/text-translator/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  uuid = "text_translator@awamper.gmail.com";
> +
> +  patches = [
> +    (substituteAll {
> +      src = ./fix-deps.patch;
> +      trans = "${translate-shell}/bin/trans";
> +      clutter = "${clutter}/lib/girepository-1.0";
> +      gstPlugins = "${gst_all_1.gst-plugins-base}/lib/gstreamer-1.0";

```suggestion
      gstBase = "${gst_all_1.gst-plugins-base}/lib/gstreamer-1.0";
```
