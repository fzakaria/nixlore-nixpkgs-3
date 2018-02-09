From: "samdroid-apps" <samdroid-apps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add presentation app Spice Up
Date: Fri, 09 Feb 2018 11:12:09 +0000
Message-ID: <34546.rc167200983@nixpkgs.nixlore.dev>
In-Reply-To: <34546.rc165890581@nixpkgs.nixlore.dev>
References: <34546@nixpkgs.nixlore.dev> <34546.rc165890581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34546#discussion_r167200983
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/spice-up/default.nix b/pkgs/applications/office/spice-up/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  };
> +  patches = [ ./0001-Remove-environment-dependant-CMake-configuration.patch ];
> +
> +  XDG_DATA_DIRS = [ "${granite}/share" "${gnome3.libgee}/share" ];
> +
> +  # Add extra packages to the VAPI path
> +  # There is no environment variable, so we must edit the CMakeLists.txt
> +  postPatch = ''

Err, so when testing without removing the postPatch, it is broken.

So vala uses the [this function](https://github.com/GNOME/vala/blob/cd7f8f8ec99e5b4539c91d349a5229f7728351f4/vala/valacodecontext.vala#L562-L593) to lookup vapis in the path.  It calls `g_get_system_data_dirs ()`. That uses XDG spec:

>  $XDG_DATA_DIRS defines the preference-ordered set of base directories to search for data files in addition to the $XDG_DATA_HOME base directory. The directories in $XDG_DATA_DIRS should be **seperated with a colon ':'. **

So it was just broken because of a colon (whereas nix seems to default to space separated).
