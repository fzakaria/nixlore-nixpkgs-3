From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init gerbera package and reuse mediatomb service
Date: Thu, 12 Mar 2020 19:50:43 +0000
Message-ID: <82429.rc391854332@nixpkgs.nixlore.dev>
In-Reply-To: <82429.patch.4cf30b1a05a9@nixpkgs.nixlore.dev>
References: <82429@nixpkgs.nixlore.dev> <82429.patch.4cf30b1a05a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82429#discussion_r391854332
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mediatomb.nix b/nixos/modules/services/misc/mediatomb.nix
> @@ -206,20 +219,20 @@ in {
>  
>        dataDir = mkOption {
>          type = types.path;
> -        default = "/var/lib/mediatomb";
> +        default = "/var/lib/" + name;

This will cause existing installations to mysteriously break. Either leaving the default to `mediatomb` or explicitly mentioning this in release notes is a good idea.
