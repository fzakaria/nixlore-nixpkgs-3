From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: init at 1.2.00.32451
Date: Thu, 12 Dec 2019 10:12:18 +0000
Message-ID: <75505.rc357060668@nixpkgs.nixlore.dev>
In-Reply-To: <75505.rc356717138@nixpkgs.nixlore.dev>
References: <75505@nixpkgs.nixlore.dev> <75505.rc356717138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75505#discussion_r357060668
X-GitHub-Login: liff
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

Thanks, I added it to `rpath` like in the Slack derivation rather than `LD_LIBRARY_PATH`. Does that work equally well for you? For some reason I cannot reproduce the error.
