From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add networkd notify
Date: Wed, 01 Feb 2017 06:51:06 +0000
Message-ID: <21593.rc98836327@nixpkgs.nixlore.dev>
In-Reply-To: <21593.rc98836142@nixpkgs.nixlore.dev>
References: <21593@nixpkgs.nixlore.dev> <21593.rc98836142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21593#discussion_r98836327
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/networdk-notify/default.nix b/pkgs/applications/misc/networdk-notify/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = version;
> +    sha256 = "006d8qmmk0jg0a3fbl2q934wmmhx9n7c156i34i9zgzapdhhacq6";
> +  };
> +
> +  propagatedBuildInputs = with pythonPackages; [ dbus-python ];
> +
> +  phases = [ "unpackPhase" "installPhase" ];
> +

Upstream also has a number of hardcoded file names - we probably need to replace those ```/usr/bin/networkctl``` and ```/usr/bin/iwconfig```.
