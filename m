From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Tue, 10 Mar 2020 03:26:47 +0000
Message-ID: <78810.rc390076389@nixpkgs.nixlore.dev>
In-Reply-To: <78810.patch.32bf8d41ec7d@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev> <78810.patch.32bf8d41ec7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#discussion_r390076389
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -0,0 +1,541 @@
> [...]
> +        User = cfg.user;
> +        Group = cfg.group;
> +        WorkingDirectory = cfg.package;
> +        EnvironmentFile = "/var/lib/mastodon/.secrets_env";
> +        PrivateTmp = true;
> +        LogsDirectory = "mastodon";
> +        StateDirectory = "mastodon";
> +      };

```suggestion
      };
      path = with pkgs; [ file imagemagick ffmpeg ];
```

sidekiq needs these dependencies too
