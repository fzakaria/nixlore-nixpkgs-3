From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-twitch: init a unstable-2019-05-20
Date: Tue, 10 Dec 2019 00:29:11 +0000
Message-ID: <72217.rc355767123@nixpkgs.nixlore.dev>
In-Reply-To: <72217.rc340129024@nixpkgs.nixlore.dev>
References: <72217@nixpkgs.nixlore.dev> <72217.rc340129024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72217#discussion_r355767123
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gnome-twitch/default.nix b/pkgs/applications/video/gnome-twitch/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "vinszent";
> +    repo = "gnome-twitch";
> +    rev = "8e774a04fdd15fa4c9990918bf89295a232d1715";
> +    sha256 = "0pvxfwbv4fms2d0sp43jw83kp1i6gq03kg6gwy8b1fhp473gxrfj";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig meson cmake ninja wrapGAppsHook python3 ];

Meson tries to find CMake in case some dependency needs to be found using it but usually, `pkg-config` is enough.
