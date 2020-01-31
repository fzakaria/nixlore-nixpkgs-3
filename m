From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfpc: Fix gstreamer video playback issue #73321
Date: Fri, 31 Jan 2020 01:00:23 +0000
Message-ID: <78125.c580533137@nixpkgs.nixlore.dev>
In-Reply-To: <78125@nixpkgs.nixlore.dev>
References: <78125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78125#issuecomment-580533137
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @KnairdA
> I don't get any error, like before. If I run nix-shell with --pure flag I get "Could not acquire DBus bus." on start. If I run with fluxbox instead of mate I also get
> 
> ```
> (pdfpc:1185): dbind-WARNING **: 21:24:36.351: AT-SPI: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
> ```

That means `services.gnome3.at-spi2-core` isn't enabled.
