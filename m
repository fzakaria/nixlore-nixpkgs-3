From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 0.9.4 -> 0.9.5
Date: Mon, 10 Apr 2017 13:25:49 +0000
Message-ID: <24131.rc110653394@nixpkgs.nixlore.dev>
In-Reply-To: <24131.rc109899812@nixpkgs.nixlore.dev>
References: <24131@nixpkgs.nixlore.dev> <24131.rc109899812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24131#discussion_r110653394
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildbot/worker.nix b/nixos/modules/services/continuous-integration/buildbot/worker.nix
> @@ -115,7 +116,11 @@ in {
>          User = cfg.user;
>          Group = cfg.group;
>          WorkingDirectory = cfg.home;
> -        ExecStart = "${cfg.package}/bin/buildbot-worker start --nodaemon ${cfg.buildbotDir}";
> +        Environment = "PYTHONPATH=${cfg.package}/lib/python2.7/site-packages:${pkgs.python27Packages.future}/lib/python2.7/site-packages";

@FRidh does this make sense regarding calling `twistd` natively (as suggested above in comments... previously calling `buildbot start --nodaemon`)? is there another way to set PYTHONPATH other than the systemd's unit Environment? perhaps an example of `provide a Python on PATH that has everything set up already`?
