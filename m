From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flexget: 2.10.82 -> 2.12.8
Date: Mon, 26 Feb 2018 23:44:01 +0000
Message-ID: <35557.rc170773720@nixpkgs.nixlore.dev>
In-Reply-To: <35557.patch.7c680e1f3940@nixpkgs.nixlore.dev>
References: <35557@nixpkgs.nixlore.dev> <35557.patch.7c680e1f3940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35557#discussion_r170773720
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flexget/default.nix b/pkgs/applications/networking/flexget/default.nix
> @@ -1,80 +1,48 @@
> [...]
> -, transmission
> -, deluge
> -, config
> +{ lib, config, python
> +, delugeSupport ? true, deluge ? null
>  }:
>  
> +assert delugeSupport -> deluge != null;

so unless I do an override the assertion will break? Wouldn’t it be better to set a sensitive default (no deluge support or deuge not null by default) to make a setup easier?
