From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitolite: customize .gitolite.rc declaratively
Date: Wed, 13 Sep 2017 18:50:20 +0000
Message-ID: <29295.rc138707433@nixpkgs.nixlore.dev>
In-Reply-To: <29295.rc138680025@nixpkgs.nixlore.dev>
References: <29295@nixpkgs.nixlore.dev> <29295.rc138680025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29295#discussion_r138707433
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

Do you mind changing the IO redirect to the end of the line? My guess is that having it at end-of-line is more common and people reading the code won't have to stop and think about what the code does if it looks more familiar. (At least that's how I feel.)
