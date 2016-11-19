From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containers module: Add tmpfs options
Date: Sat, 19 Nov 2016 17:04:21 +0000
Message-ID: <20557.rc88783096@nixpkgs.nixlore.dev>
In-Reply-To: <20557.patch.b8a0ce848163@nixpkgs.nixlore.dev>
References: <20557@nixpkgs.nixlore.dev> <20557.patch.b8a0ce848163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20557#discussion_r88783096
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/containers-tmpfs.nix b/nixos/tests/containers-tmpfs.nix
> @@ -0,0 +1,45 @@
> [...]
> +      virtualisation.writableStore = true;
> +      virtualisation.memorySize = 768;
> +
> +      containers.webserver =
> +        {
> +          autoStart = true;
> +          privateNetwork = true;
> +          tmpfs = [ "/var" ];

Somehow I think the test should do more then just mounting `/var` on tmpfs. What about mounting `/var/log` and `/var/www` on tmpfs, then place a file in `/var/www/` inside the container and check that its not there when looking at `/var/lib/containers/webserver/var/www` from the outside?

Also why do you run an httpd when your test does nothing with it. Maybe remove that.

Also what happens when you mount a directory on tmpfs where the path is not present? Something like `/var/lib/ridiculous`?
