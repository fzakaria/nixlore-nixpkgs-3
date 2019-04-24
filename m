From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix orca and re-add liblouis
Date: Wed, 24 Apr 2019 18:25:38 +0000
Message-ID: <60175.rc278259823@nixpkgs.nixlore.dev>
In-Reply-To: <60175.rc278254055@nixpkgs.nixlore.dev>
References: <60175@nixpkgs.nixlore.dev> <60175.rc278254055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60175#discussion_r278259823
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/orca/default.nix b/pkgs/applications/misc/orca/default.nix
> @@ -34,8 +34,8 @@ buildPythonApplication rec {
>    ];
>  
>    propagatedBuildInputs = [
> -    # TODO: re-add liblouis when it is fixed
> -    pygobject3 pyatspi dbus-python pyxdg brltty speechd gst-python setproctitle
> +    gobject-introspection  # Temporary fix, see https://github.com/NixOS/nixpkgs/issues/56943

Yay, I already managed to forgot it is not overridable from `buildPythonPackage` https://github.com/NixOS/nixpkgs/pull/59187

We should probably fix that.
