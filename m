From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitolite: customize .gitolite.rc declaratively
Date: Wed, 13 Sep 2017 17:03:25 +0000
Message-ID: <29295.rc138680025@nixpkgs.nixlore.dev>
In-Reply-To: <29295.patch.d6e496abe932@nixpkgs.nixlore.dev>
References: <29295@nixpkgs.nixlore.dev> <29295.patch.d6e496abe932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29295#discussion_r138680025
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitolite.nix b/nixos/modules/services/misc/gitolite.nix
> @@ -81,6 +104,12 @@ in
>        script = ''
>          cd ${cfg.dataDir}
>          mkdir -p .gitolite/logs
> +        >.gitolite.rc gitolite print-default-rc

I didn't know IO redirection could be done at the start of the line.
