From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildbot: 0.9.0rc4 -> 0.9.0.post1
Date: Tue, 13 Dec 2016 09:55:30 +0000
Message-ID: <19759.rc92132095@nixpkgs.nixlore.dev>
In-Reply-To: <19759.patch.13737257f239@nixpkgs.nixlore.dev>
References: <19759@nixpkgs.nixlore.dev> <19759.patch.13737257f239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19759#discussion_r92132095
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildbot/master.nix b/nixos/modules/services/continuous-integration/buildbot/master.nix
> @@ -233,19 +229,18 @@ in {
> [...]
>          Group = cfg.group;
>          WorkingDirectory = cfg.home;
> +        ExecStart = "${cfg.package}/bin/buildbot start ${cfg.buildbotDir}";
>        };
>  
>        preStart = ''
>          mkdir -vp ${cfg.buildbotDir}
>          chown -c ${cfg.user}:${cfg.group} ${cfg.buildbotDir}

oh, this should have been "-R", or we need fixed uid/gid for buildbot!
