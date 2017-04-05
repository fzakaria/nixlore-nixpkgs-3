From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 0.9.4 -> 0.9.5
Date: Wed, 05 Apr 2017 12:42:18 +0000
Message-ID: <24131.rc109904302@nixpkgs.nixlore.dev>
In-Reply-To: <24131.rc109899495@nixpkgs.nixlore.dev>
References: <24131@nixpkgs.nixlore.dev> <24131.rc109899495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24131#discussion_r109904302
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildbot/master.nix b/nixos/modules/services/continuous-integration/buildbot/master.nix
> @@ -212,29 +208,30 @@ in {
> [...]
>        serviceConfig = {
>          Type = "simple";
>          User = cfg.user;
>          Group = cfg.group;
>          WorkingDirectory = cfg.home;
> -        ExecStart = "${cfg.package}/bin/buildbot start --nodaemon ${cfg.buildbotDir}";
> -      };
> +        Environment = "PYTHONPATH=${cfg.package}/lib/python2.7/site-packages:${pkgs.buildbot-plugins.www}/lib/python2.7/site-packages:${pkgs.buildbot-plugins.waterfall-view}/lib/python2.7/site-packages:${pkgs.buildbot-plugins.console-view}/lib/python2.7/site-packages:${pkgs.python27Packages.future}/lib/python2.7/site-packages:${pkgs.python27Packages.dateutil}/lib/python2.7/site-packages:${pkgs.python27Packages.six}/lib/python2.7/site-packages:${pkgs.python27Packages.sqlalchemy}/lib/python2.7/site-packages:${pkgs.python27Packages.jinja2}/lib/python2.7/site-packages:${pkgs.python27Packages.markupsafe}/lib/python2.7/site-packages:${pkgs.python27Packages.sqlalchemy_migrate}/lib/python2.7/site-packages:${pkgs.python27Packages.tempita}/lib/python2.7/site-packages:${pkgs.python27Packages.decorator}/lib/python2.7/site-packages:${pkgs.python27Packages.sqlparse}/lib/python2.7/site-packages:${pkgs.python27Packages.txaio}/lib/python2.7/site-packages:${pkgs.python27Packages.autobahn}/lib/python2.7/site-packages:${pkgs.python27Packages.pyjwt}/lib/python2.7/site-packages:${pkgs.python27Packages.distro}/lib/python2.7/site-packages:${pkgs.python27Packages.pbr}/lib/python2.7/site-packages:${pkgs.python27Packages.urllib3}/lib/python2.7/site-packages";

This is a workaround due to the python environment no longer being set correctly as of https://github.com/NixOS/nixpkgs/commit/49b20e5569c584f2f2db6475ab6ab63ee7d62116 and https://github.com/NixOS/nixpkgs/commit/ca5a1d927f13c4c36e2112c68b3512eda5f76e0c . As of these two commits, the package builds, but does not run correctly due to missing PYTHONPATH. I think @copumpkin mentioned the issue may be with `makeWrapper` and should be fixed separately globally. once that is fixed, this can be removed.
