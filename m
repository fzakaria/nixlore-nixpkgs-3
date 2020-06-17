From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.ihatemoney: 4.1 -> 4.2
Date: Wed, 17 Jun 2020 21:00:55 +0000
Message-ID: <85023.rc441831609@nixpkgs.nixlore.dev>
In-Reply-To: <85023.rc441154647@nixpkgs.nixlore.dev>
References: <85023@nixpkgs.nixlore.dev> <85023.rc441154647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85023#discussion_r441831609
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ihatemoney/default.nix b/nixos/modules/services/web-apps/ihatemoney/default.nix
> @@ -132,6 +132,9 @@ in
>              chdir = "${pkg}/${pkg.pythonModule.sitePackages}/ihatemoney";
>              env = [ "IHATEMONEY_SETTINGS_FILE_PATH=${configFile}" ];
>              pythonPackages = self: [ self.ihatemoney ];
> +            # workaround for https://github.com/unbit/uwsgi/issues/1126
> +            # probably fixed in uwsgi 2.0.19 https://github.com/unbit/uwsgi/commit/d0444450a195f218456a2149d9c2066afa0ae52a

Either that, or in its own PR (and ping me for review), or hope that somebody else does it soon ;)
