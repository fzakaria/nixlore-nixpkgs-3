From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xosview2: init at 2.2.2
Date: Sat, 21 Oct 2017 05:27:18 +0000
Message-ID: <30629.rc146097202@nixpkgs.nixlore.dev>
In-Reply-To: <30629.patch.5bc4ef873717@nixpkgs.nixlore.dev>
References: <30629@nixpkgs.nixlore.dev> <30629.patch.5bc4ef873717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30629#discussion_r146097202
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xosview2/default.nix b/pkgs/tools/X11/xosview2/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +      Since xosview renders all graphics with core X11 drawing methods, you can
> +      run it on one machine and display it on another. This works even if your
> +      other host is an operating system not running an X server inside a
> +      virtual machine running on a physically different host. If you can
> +      connect to it on a network, then you can popup an xosview instance and
> +      monitor what is going on.
> +    '';

As mentioned at https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes, `description` should be a short one line description, so maybe just the first sentence:

    description = "Lightweight program that gathers information from your operating system and displays it in graphical form";

You could additionally put the whole thing under `longDescription` if you'd like to.
