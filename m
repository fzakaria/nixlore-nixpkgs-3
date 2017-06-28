From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nylas-mail: 2.0.32
Date: Wed, 28 Jun 2017 17:28:48 +0000
Message-ID: <25600.rc124604207@nixpkgs.nixlore.dev>
In-Reply-To: <25600.rc124378927@nixpkgs.nixlore.dev>
References: <25600@nixpkgs.nixlore.dev> <25600.rc124378927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25600#discussion_r124604207
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/nylas-mail/default.nix b/pkgs/applications/networking/mailreaders/nylas-mail/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +    nodejs
> +    nspr
> +    nss
> +    pango
> +    python2
> +    udev
> +    wget
> +    xorg.libX11

No. You're passing the entire `xorg` package set to the expression. What I'm saying is instead of accessing `xorg.libX11`, pass `libX11` to the expression directly. Putting things in `propagatedBuildInputs` has nothing to do with it (nor is it really appropriate).
