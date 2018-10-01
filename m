From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adapta-gtk-theme: 3.94.0.149 -> 3.95.0.1
Date: Mon, 01 Oct 2018 20:03:08 +0000
Message-ID: <47619.rc221738114@nixpkgs.nixlore.dev>
In-Reply-To: <47619.rc221726111@nixpkgs.nixlore.dev>
References: <47619@nixpkgs.nixlore.dev> <47619.rc221726111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47619#discussion_r221738114
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/themes/adapta/default.nix b/pkgs/misc/themes/adapta/default.nix
> @@ -34,9 +34,10 @@ stdenv.mkDerivation rec {
> [...]
>    configureFlags = [
> -    "--disable-gtk_legacy"
> -    "--disable-gtk_next"
> -    "--disable-unity"
> +    "--disable-gtk_next" # GTK 4.0
> +    "--enable-gnome"
> +    "--enable-parallel"
> +    "--enable-plank"

Well only reason I think we should go out of our way is for something like GTK 4.0...

Since it's not available yet! And AFAIK is still very much WIP and it's really really not worth building icons and putting them on your drive in anticipation or something.  So much so that I don't really think that anyone will find that a controversial stance (famous last words!) so LMK if that's not true please :).

I think the configure script disables that by default and I left it since it was there before and didn't want it to look like this may enable it.

The logic about enabling gnome was unclear so it seemed best to just ask for it.  Honestly I'm not sure I knew about plank but it's packaged in our repository so that's good enough for me in terms of "maybe someone'll want it".

I don't think it's worth the complexity to add flags here-- although maybe I'd feel differently if i looked at disk usage and it made a big difference.  All I know is in the last 24 hours i installed most of the icon/gtk themes in our repository (and they're still there so I can hop between while being picky and such) and if that sort of waste didn't motivate GC'ing or free'ing some roots I'm done with then I think we're good.

Very long answer short, I think this is good as-is and hopefully in the long reply you have an answer to your question about why we're not using GTK 4-- the key is it's "next" not "latest".
