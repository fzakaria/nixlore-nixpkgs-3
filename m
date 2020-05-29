From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mattermost: 5.15.0 -> 5.20.1
Date: Fri, 29 May 2020 23:13:03 +0000
Message-ID: <82172.rc432777956@nixpkgs.nixlore.dev>
In-Reply-To: <82172.patch.18eb593b5c84@nixpkgs.nixlore.dev>
References: <82172@nixpkgs.nixlore.dev> <82172.patch.18eb593b5c84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82172#discussion_r432777956
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
> @@ -207,8 +206,7 @@ in
>            PermissionsStartOnly = true;
>            User = cfg.user;
>            Group = cfg.group;
> -          ExecStart = "${pkgs.mattermost}/bin/mattermost" +
> -            (lib.optionalString (!cfg.mutableConfig) " -c ${database}");

Why is this changing?

Was it wrong before, or is there a change in the verison upgrade that makes it wrong?

Please also write the answer into the commit message.
