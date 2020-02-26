From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-mpv-shim: init at 1.7.12
Date: Wed, 26 Feb 2020 23:26:01 +0000
Message-ID: <77884.rc384828862@nixpkgs.nixlore.dev>
In-Reply-To: <77884.patch.b1dde611d495@nixpkgs.nixlore.dev>
References: <77884@nixpkgs.nixlore.dev> <77884.patch.b1dde611d495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77884#discussion_r384828862
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/plex-mpv-shim/default.nix b/pkgs/applications/video/plex-mpv-shim/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  propagatedBuildInputs = [ mpv requests mpv-jsonipc ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/iwalton3/plex-mpv-shim";
> +    description = "Allows casting of videos to MPV via the Plex mobile and web app.";
> +    license = licenses.mit;
> +    platforms = platforms.linux ++ platforms.darwin;

let buildPythonApplication determine platforms, unless your have restricted platforms
```suggestion
```
