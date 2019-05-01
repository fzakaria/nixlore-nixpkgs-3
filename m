From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: Unbreak the gitea-dump module
Date: Wed, 01 May 2019 20:29:23 +0000
Message-ID: <60669.c488409250@nixpkgs.nixlore.dev>
In-Reply-To: <60669@nixpkgs.nixlore.dev>
References: <60669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60669#issuecomment-488409250
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this change by adding `systemd.services.gitea-dump.environment.GITEA_CUSTOM = "${config.services.gitea.stateDir}/custom";` to my production gitea system that still runs on 18.09 where it's also dead.
