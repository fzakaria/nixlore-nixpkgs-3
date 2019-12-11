From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: init at 1.2.00.32451
Date: Wed, 11 Dec 2019 16:55:34 +0000
Message-ID: <75505.rc356717138@nixpkgs.nixlore.dev>
In-Reply-To: <75505.patch.8dbf931593a3@nixpkgs.nixlore.dev>
References: <75505@nixpkgs.nixlore.dev> <75505.patch.8dbf931593a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75505#discussion_r356717138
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

I have been able to start Teams by adding this to the `modulePath`. I do not know if it is a good practice (Slack derivation seems to use it).

```suggestion
  ] + ":${stdenv.cc.cc.lib}/lib64";
```
