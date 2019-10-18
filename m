From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atheme: init at 7.2.10-r2
Date: Fri, 18 Oct 2019 13:12:19 +0000
Message-ID: <71247.rc336482986@nixpkgs.nixlore.dev>
In-Reply-To: <71247.rc336243014@nixpkgs.nixlore.dev>
References: <71247@nixpkgs.nixlore.dev> <71247.rc336243014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71247#discussion_r336482986
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/irc/atheme/default.nix b/pkgs/servers/irc/atheme/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    "--with-libidn"
> +    "--with-cracklib"
> +    "--enable-large-net"
> +    "--enable-contrib"
> +    "--enable-reproducible-builds"
> +  ];
> +
> +  src = fetchgit {

`src` is now between configureFlags and nativeBuildInputs. Can you move `configureFlags` after `src`?
