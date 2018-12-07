From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] octoprint: 1.3.8 -> 1.3.9
Date: Fri, 07 Dec 2018 16:14:30 +0000
Message-ID: <51610.rc239862461@nixpkgs.nixlore.dev>
In-Reply-To: <51610.patch.f9fc51c5533a@nixpkgs.nixlore.dev>
References: <51610@nixpkgs.nixlore.dev> <51610.patch.f9fc51c5533a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51610#discussion_r239862461
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/plugins.nix b/pkgs/applications/misc/octoprint/plugins.nix
> @@ -42,6 +44,28 @@ let
> [...]
> +      };
> +
> +      propagatedBuildInputs = with python2Packages; [ paho-mqtt ];
> +
> +      meta = with stdenv.lib; {
> +        homepage = https://github.com/OctoPrint/OctoPrint-MQTT;
> +        description = "Publish printer status MQTT";
> +        platforms = platforms.all;

is already set
