From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nylas-mail: 2.0.32
Date: Thu, 11 May 2017 02:52:24 +0000
Message-ID: <25600.rc115896232@nixpkgs.nixlore.dev>
In-Reply-To: <25600.patch.407324faa9b1@nixpkgs.nixlore.dev>
References: <25600@nixpkgs.nixlore.dev> <25600.patch.407324faa9b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25600#discussion_r115896232
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/nylas-mail/default.nix b/pkgs/applications/networking/mailreaders/nylas-mail/default.nix
> @@ -0,0 +1,138 @@
> [...]
> +             --set-rpath ${gcc-unwrapped.lib}/lib \
> +        $out/share/nylas-mail/resources/apm/bin/node
> +   '';
> +
> +   meta = with stdenv.lib; {
> +     description = "pen-source mail client built on the modern web with Electron, React, and Flux";
> +     longDescription = ''
> +        Nylas Mail is an open-source mail client built on the modern web with Electron, React, and Flux. It is designed to be extensible, so it's easy to create new experiences and workflows around email. Nylas-Mail requires gnome3 keyring. It can be enabled with "services.gnome3.gnome-keyring.enable = true;".

The last two sents should be put in a new line. As it is currently (buried down), it is easy for people to miss.

I think the statement should be more imperative, as it is required to have the daemon running after all.
"To run nylas-mail, an additional manual step is required. Make sure to have `services.gnome3.gnome-keyring.enable = true;` in your configuration.nix before running nylas-mail. If you happen to miss this step, you should remove ~/.nylas-mail and ~/.config/Nylas\ Mail for a blank setup".
