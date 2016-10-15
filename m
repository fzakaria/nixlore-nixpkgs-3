From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Initialize Hound package / module
Date: Sat, 15 Oct 2016 10:59:05 +0000
Message-ID: <19498.rc83530011@nixpkgs.nixlore.dev>
In-Reply-To: <19498.rc83430213@nixpkgs.nixlore.dev>
References: <19498@nixpkgs.nixlore.dev> <19498.rc83430213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19498#discussion_r83530011
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -276,6 +276,7 @@
>        telegraf = 256;
>        gitlab-runner = 257;
>        postgrey = 258;
> +      hound = 259;

I'm really not sold on using preStart's to chmod a bunch of data. One of my hound installs has 700GB of owned data. I definitely don't want to be running chmod during a restart.
