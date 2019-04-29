From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rambox-pro: init at 1.1.2
Date: Mon, 29 Apr 2019 06:59:45 +0000
Message-ID: <60380.rc279251656@nixpkgs.nixlore.dev>
In-Reply-To: <60380.rc279217946@nixpkgs.nixlore.dev>
References: <60380@nixpkgs.nixlore.dev> <60380.rc279217946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60380#discussion_r279251656
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix b/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  dontBuild = true;
> +  dontStrip = true;
> +
> +  buildInputs = [ nss xorg.libxkbfile ];
> +  nativeBuildInputs = [ autoPatchelfHook makeWrapper nodePackages.asar ];
> +
> +  src = fetchurl {

I'm completely open to feedback on this one but from what I understand fetchFromGithub is aimed at fetching a commit from the repository but sadly in this case there are no commits after the initial README.md because the application is "nonfree" so no source code is provided.

The only place to grab the releases is under "Releases" on GitHub.

Again though - this may be possible and I just don't know about it.
