From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Drop obsolete wayland compositors
Date: Sun, 16 Jun 2019 14:26:43 +0000
Message-ID: <63195.rc294086837@nixpkgs.nixlore.dev>
In-Reply-To: <63195.patch.dccd2ca171bb@nixpkgs.nixlore.dev>
References: <63195@nixpkgs.nixlore.dev> <63195.patch.dccd2ca171bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63195#discussion_r294086837
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18401,10 +18398,7 @@ in
>      pulseSupport = config.pulseaudio or false;
>    };
>  
> -  velox = callPackage ../applications/window-managers/velox {
> -    stConf = config.st.conf or null;
> -    stPatches = config.st.patches or null;
> -  };
> +  way-cooler = callPackage ../applications/window-managers/way-cooler {};

Any reason for moving `way-cooler` here?

Normally the attributes within categories should be sorted alphabetically, but especially this part of the file is pretty messed up anyway...
