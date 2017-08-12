From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox syncserver service: fix PYTHONPATH
Date: Sat, 12 Aug 2017 10:32:17 +0000
Message-ID: <28188.rc132815336@nixpkgs.nixlore.dev>
In-Reply-To: <28188.rc132815147@nixpkgs.nixlore.dev>
References: <28188@nixpkgs.nixlore.dev> <28188.rc132815147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28188#discussion_r132815336
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firefox/sync-server.nix b/nixos/modules/services/networking/firefox/sync-server.nix
> @@ -124,7 +124,13 @@ in
>        description = "Firefox Sync Server";
>        wantedBy = [ "multi-user.target" ];
>        path = [ pkgs.pythonPackages.pasteScript pkgs.coreutils ];
> -      environment.PYTHONPATH = "${pkgs.pythonPackages.syncserver}/lib/${pkgs.pythonPackages.python.libPrefix}/site-packages";

I don't know what you mean by that. How would I do it ? I'm not very familiar with python+nix
