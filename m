From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add libirecovery and idevicerestore
Date: Sun, 14 Apr 2019 01:00:38 +0000
Message-ID: <59427.rc275137046@nixpkgs.nixlore.dev>
In-Reply-To: <59427.rc275135473@nixpkgs.nixlore.dev>
References: <59427@nixpkgs.nixlore.dev> <59427.rc275135473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59427#discussion_r275137046
X-GitHub-Login: worldofpeace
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

> That looks sensible, is placeholder explained somewhere? I haven't seen it yet.

> Derivation attributes can now reference the outputs of the derivation using the `placeholder` builtin function.

I couldn't find anymore than that. So the source is probably the docs.

> I am not sure, I've only used the idevicerestore binary so far, and do not know what other downstreams of the lib can do if more is done with the udev rule. I'll add a comment so that other's doing more with it have an easier time.

It seems they exist to allow non-root users access to DFU/Recovery mode https://github.com/libimobiledevice/libirecovery/commit/b1bc747824c21749d3d09c1aa6b1ce71087cd8cd.
Seems kinda particular.
