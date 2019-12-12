From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: init at 1.2.00.32451
Date: Thu, 12 Dec 2019 11:34:30 +0000
Message-ID: <75505.rc357096838@nixpkgs.nixlore.dev>
In-Reply-To: <75505.rc356717138@nixpkgs.nixlore.dev>
References: <75505@nixpkgs.nixlore.dev> <75505.rc356717138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75505#discussion_r357096838
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams/default.nix b/pkgs/applications/networking/instant-messengers/teams/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +  ];
> +
> +  # Teams loads these dynamically.
> +  modulePath = stdenv.lib.makeLibraryPath [
> +    systemd # for libudev
> +    libsecret
> +    libgnome-keyring
> +  ];

Strangely, it does not work with the addition to `rpath`, but it does work with it added to `modulePath`. I'm not really sure why, I'm curious to understand why it behaves this way. I'll do some `strace` digging.
