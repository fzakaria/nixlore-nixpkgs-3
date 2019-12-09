From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dupeguru: init at 4.0.4
Date: Mon, 09 Dec 2019 20:15:37 +0000
Message-ID: <75054.rc355661622@nixpkgs.nixlore.dev>
In-Reply-To: <75054.patch.c2cf629a20c9@nixpkgs.nixlore.dev>
References: <75054@nixpkgs.nixlore.dev> <75054.patch.c2cf629a20c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75054#discussion_r355661622
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dupeguru/default.nix b/pkgs/applications/misc/dupeguru/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  nativeBuildInputs = [ 
> +    gettext 
> +    python37Packages.setuptools
> +    qt5.wrapQtAppsHook
> +  ];
> +
> +  buildInputs = [
> +    (python37.buildEnv.override {

Why not `python.withPackages`?
