From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] michabo: init at 0.1
Date: Thu, 01 Aug 2019 17:09:02 +0000
Message-ID: <63330.rc309804370@nixpkgs.nixlore.dev>
In-Reply-To: <63330.rc309645867@nixpkgs.nixlore.dev>
References: <63330@nixpkgs.nixlore.dev> <63330.rc309645867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63330#discussion_r309804370
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/michabo/default.nix b/pkgs/applications/misc/michabo/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    qmake
> +  ];
> +  buildInputs = [
> +    qtbase
> +    qtwebsockets
> +  ];
> +
> +  configurePhase = "qmake michabo.pro DESTDIR=$out/bin";

Nice! didn't know about qmakeFlags and placeholder, thanks for the suggestion. I updated the commit.

I'll report the .pro problem upstream.
