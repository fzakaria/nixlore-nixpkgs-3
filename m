From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noti: init at 3.1.0
Date: Thu, 06 Sep 2018 19:59:36 +0000
Message-ID: <46111.rc215757879@nixpkgs.nixlore.dev>
In-Reply-To: <46111.patch.f1c30cf77227@nixpkgs.nixlore.dev>
References: <46111@nixpkgs.nixlore.dev> <46111.patch.f1c30cf77227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46111#discussion_r215757879
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/noti/default.nix b/pkgs/tools/misc/noti/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  goPackagePath = "github.com/variadico/noti";
> +
> +  goDeps = ./deps.nix;
> +
> +  preBuild = ''
> +    buildFlagsArray+=("-ldflags" "-X ${goPackagePath}/internal/command.Version=${version}")

Can you explain what this is good for?
