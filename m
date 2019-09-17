From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ihatemoney: init at 4.1 plus module and test
Date: Tue, 17 Sep 2019 16:10:34 +0000
Message-ID: <68973.rc325258376@nixpkgs.nixlore.dev>
In-Reply-To: <68973.patch.32d2266d0df1@nixpkgs.nixlore.dev>
References: <68973@nixpkgs.nixlore.dev> <68973.patch.32d2266d0df1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68973#discussion_r325258376
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ihatemoney/default.nix b/nixos/modules/services/web-apps/ihatemoney/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +            uid = user;
> +            gid = group;
> +            # apparently flask uses threads: https://github.com/spiral-project/ihatemoney/commit/c7815e48781b6d3a457eaff1808d179402558f8c
> +            enable-threads = true;
> +            module = "wsgi:application";
> +            chdir = "${pkg}/${pkg.pythonModule.sitePackages}/ihatemoney";
> +            env = [ "IHATEMONEY_SETTINGS_FILE_PATH=${configFile}" ];
> +            pythonPackages = self: [ self.ihatemoney ];

and here as well?
