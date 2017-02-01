From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add networkd notify
Date: Wed, 01 Feb 2017 06:49:28 +0000
Message-ID: <21593.rc98836207@nixpkgs.nixlore.dev>
In-Reply-To: <21593.patch.cb09e1849237@nixpkgs.nixlore.dev>
References: <21593@nixpkgs.nixlore.dev> <21593.patch.cb09e1849237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21593#discussion_r98836207
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/networdk-notify/default.nix b/pkgs/applications/misc/networdk-notify/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "wavexx";
> +    repo = "networkd-notify";
> +    rev = version;
> +    sha256 = "006d8qmmk0jg0a3fbl2q934wmmhx9n7c156i34i9zgzapdhhacq6";
> +  };
> +
> +  propagatedBuildInputs = with pythonPackages; [ dbus-python ];

Upstream mentions other dependencies:

> The following software is currently required for networkd-notify:
>   Python (3.x or 2.7)
>   PyGObject/PyGI (python-gi)
>   Python D-Bus (python-dbus)
>   wireless-tools
