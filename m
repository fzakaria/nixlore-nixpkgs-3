From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add libirecovery and idevicerestore
Date: Sun, 14 Apr 2019 00:39:28 +0000
Message-ID: <59427.rc275136744@nixpkgs.nixlore.dev>
In-Reply-To: <59427.rc275135473@nixpkgs.nixlore.dev>
References: <59427@nixpkgs.nixlore.dev> <59427.rc275135473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59427#discussion_r275136744
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libirecovery/default.nix b/pkgs/development/libraries/libirecovery/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    libusb
> +    readline
> +  ];
> +
> +  preConfigure = "NOCONFIGURE=1 ./autogen.sh";
> +
> +  configureFlags = [
> +    "--with-udevrulesdir=$out/lib/udev/rules.d"

That looks sensible, is `placeholder` explained somewhere? I haven't seen it yet.

> Also, does this need a nixos configuration?

I am not sure, I've only used the `idevicerestore` binary so far, and do not know what other downstreams of the lib can do if more is done with the udev rule. I'll add a comment so that other's doing more with it have an easier time.

(CC @matthewbauer because https://aur.archlinux.org/packages/libirecovery-git/ suggests you know at least a little bit about this package, just in case.)
