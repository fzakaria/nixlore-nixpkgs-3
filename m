From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripcord: init at 0.4.23
Date: Sun, 23 Feb 2020 03:04:02 +0000
Message-ID: <80402.rc382959531@nixpkgs.nixlore.dev>
In-Reply-To: <80402.patch.a4191571d666@nixpkgs.nixlore.dev>
References: <80402@nixpkgs.nixlore.dev> <80402.patch.a4191571d666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80402#discussion_r382959531
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ripcord/default.nix b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  targetPkgs = pkgs: appimageTools.defaultFhsEnvArgs.targetPkgs pkgs ++ (with pkgs; [ ]);
> +
> +  extraBuildCommands = ''
> +    # Begin patch to fix https://dev.cancel.fm/tktview?name=d2dc78360c
> +    chmod u+w ./etc
> +
> +    # Realise fonts by one level
> +    rm ./etc/fonts && mkdir ./etc/fonts

at a glance I don't see a `/etc/fonts` at all in the chroot (before this)
