From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leap-motion: init at 2.3.1
Date: Sun, 06 Oct 2019 11:39:05 +0000
Message-ID: <70522.rc331784543@nixpkgs.nixlore.dev>
In-Reply-To: <70522.patch.cb33096de1d3@nixpkgs.nixlore.dev>
References: <70522@nixpkgs.nixlore.dev> <70522.patch.cb33096de1d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70522#discussion_r331784543
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/leap-motion/default.nix b/pkgs/misc/leap-motion/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    dpkg
> +  ];
> +
> +  unpackPhase = ''
> +    tar xvf $src; 
> +    dpkg-deb -x Leap_Motion_Installer_Packages_release_public_linux/Leap-2.3.1+31549-x64.deb .;

What are these trailing semicolons for?
